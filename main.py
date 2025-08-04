from fastapi import FastAPI, Request, Depends, HTTPException, status, Form
from fastapi.responses import HTMLResponse, RedirectResponse
from fastapi.staticfiles import StaticFiles
from fastapi.templating import Jinja2Templates
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
import os
from dotenv import load_dotenv
from supabase import create_client, Client
from datetime import datetime, timedelta
from jose import JWTError, jwt
from passlib.context import CryptContext
from pydantic import BaseModel
from typing import Optional
import uvicorn

# Load environment variables
load_dotenv()

# Initialize FastAPI app
app = FastAPI(title="FastSale Online", description="نظام إدارة المبيعات والمخازن")

# Mount static files
app.mount("/static", StaticFiles(directory="static"), name="static")

# Templates
templates = Jinja2Templates(directory="templates")

# Supabase client
supabase_url = os.getenv("SUPABASE_URL")
supabase_key = os.getenv("SUPABASE_KEY")

# Check if Supabase credentials are provided
if supabase_url and supabase_key and supabase_url != "your_supabase_url_here":
    supabase: Client = create_client(supabase_url, supabase_key)
else:
    supabase = None
    print("⚠️  تحذير: لم يتم تكوين Supabase. يرجى تحديث ملف .env بالبيانات الصحيحة")

# Security
SECRET_KEY = os.getenv("SECRET_KEY")
ALGORITHM = os.getenv("ALGORITHM")
ACCESS_TOKEN_EXPIRE_MINUTES = int(os.getenv("ACCESS_TOKEN_EXPIRE_MINUTES", 30))

pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")
security = HTTPBearer()

# Models
class UserLogin(BaseModel):
    username: str
    password: str

class UserRegister(BaseModel):
    username: str
    email: str
    password: str
    full_name: str

class Token(BaseModel):
    access_token: str
    token_type: str

# Utility functions
def verify_password(plain_password, hashed_password):
    return pwd_context.verify(plain_password, hashed_password)

def get_password_hash(password):
    return pwd_context.hash(password)

def create_access_token(data: dict, expires_delta: Optional[timedelta] = None):
    to_encode = data.copy()
    if expires_delta:
        expire = datetime.utcnow() + expires_delta
    else:
        expire = datetime.utcnow() + timedelta(minutes=15)
    to_encode.update({"exp": expire})
    encoded_jwt = jwt.encode(to_encode, SECRET_KEY, algorithm=ALGORITHM)
    return encoded_jwt

def get_current_user(credentials: HTTPAuthorizationCredentials = Depends(security)):
    credentials_exception = HTTPException(
        status_code=status.HTTP_401_UNAUTHORIZED,
        detail="Could not validate credentials",
        headers={"WWW-Authenticate": "Bearer"},
    )
    try:
        payload = jwt.decode(credentials.credentials, SECRET_KEY, algorithms=[ALGORITHM])
        username: str = payload.get("sub")
        if username is None:
            raise credentials_exception
    except JWTError:
        raise credentials_exception
    
    # Get user from Supabase (if available)
    if supabase:
        result = supabase.table("users").select("*").eq("username", username).execute()
        if not result.data:
            raise credentials_exception
        return result.data[0]
    else:
        # Return demo user for testing
        return {
            "id": "demo-user-id",
            "username": username,
            "full_name": "مستخدم تجريبي",
            "email": "demo@example.com"
        }

# Routes
@app.get("/", response_class=HTMLResponse)
async def home(request: Request):
    """الصفحة الرئيسية"""
    return templates.TemplateResponse("index.html", {"request": request})

@app.get("/login", response_class=HTMLResponse)
async def login_page(request: Request):
    """صفحة تسجيل الدخول"""
    return templates.TemplateResponse("login.html", {"request": request})

@app.post("/login")
async def login(request: Request, username: str = Form(...), password: str = Form(...)):
    """تسجيل الدخول"""
    try:
        if supabase:
            # Check user in Supabase
            result = supabase.table("users").select("*").eq("username", username).execute()
            
            if not result.data or not verify_password(password, result.data[0]["password_hash"]):
                return templates.TemplateResponse("login.html", {
                    "request": request, 
                    "error": "اسم المستخدم أو كلمة المرور غير صحيحة"
                })
            
            user = result.data[0]
        else:
            # Demo login for testing (username: admin, password: admin)
            if username == "admin" and password == "admin":
                user = {
                    "username": "admin",
                    "full_name": "المدير العام",
                    "email": "admin@fastsale.com"
                }
            else:
                return templates.TemplateResponse("login.html", {
                    "request": request, 
                    "error": "للاختبار استخدم: admin / admin"
                })
        
        access_token_expires = timedelta(minutes=ACCESS_TOKEN_EXPIRE_MINUTES)
        access_token = create_access_token(
            data={"sub": user["username"]}, expires_delta=access_token_expires
        )
        
        # Redirect to dashboard
        response = RedirectResponse(url="/dashboard", status_code=302)
        response.set_cookie(key="access_token", value=f"Bearer {access_token}", httponly=True)
        return response
        
    except Exception as e:
        return templates.TemplateResponse("login.html", {
            "request": request, 
            "error": "حدث خطأ أثناء تسجيل الدخول"
        })

@app.get("/register", response_class=HTMLResponse)
async def register_page(request: Request):
    """صفحة التسجيل"""
    return templates.TemplateResponse("register.html", {"request": request})

@app.post("/register")
async def register(
    request: Request,
    username: str = Form(...),
    email: str = Form(...),
    password: str = Form(...),
    full_name: str = Form(...)
):
    """تسجيل مستخدم جديد"""
    try:
        if supabase:
            # Check if user exists
            result = supabase.table("users").select("username").eq("username", username).execute()
            if result.data:
                return templates.TemplateResponse("register.html", {
                    "request": request, 
                    "error": "اسم المستخدم موجود بالفعل"
                })
            
            # Hash password
            hashed_password = get_password_hash(password)
            
            # Insert user
            user_data = {
                "username": username,
                "email": email,
                "password_hash": hashed_password,
                "full_name": full_name,
                "created_at": datetime.utcnow().isoformat(),
                "is_active": True
            }
            
            result = supabase.table("users").insert(user_data).execute()
            
            if result.data:
                return templates.TemplateResponse("login.html", {
                    "request": request, 
                    "success": "تم إنشاء الحساب بنجاح، يمكنك تسجيل الدخول الآن"
                })
            else:
                return templates.TemplateResponse("register.html", {
                    "request": request, 
                    "error": "حدث خطأ أثناء إنشاء الحساب"
                })
        else:
            # Demo mode - just show success message
            return templates.TemplateResponse("login.html", {
                "request": request, 
                "success": "في الوضع التجريبي - استخدم admin / admin لتسجيل الدخول"
            })
            
    except Exception as e:
        return templates.TemplateResponse("register.html", {
            "request": request, 
            "error": "حدث خطأ أثناء إنشاء الحساب"
        })

@app.get("/dashboard", response_class=HTMLResponse)
async def dashboard(request: Request):
    """لوحة التحكم الرئيسية"""
    # Check for token in cookies
    token = request.cookies.get("access_token")
    if not token:
        return RedirectResponse(url="/login")
    
    try:
        # Verify token
        token = token.replace("Bearer ", "")
        payload = jwt.decode(token, SECRET_KEY, algorithms=[ALGORITHM])
        username = payload.get("sub")
        
        # Get user info
        if supabase:
            result = supabase.table("users").select("*").eq("username", username).execute()
            if not result.data:
                return RedirectResponse(url="/login")
            user = result.data[0]
        else:
            # Demo user
            user = {
                "username": username,
                "full_name": "المدير العام",
                "email": "admin@fastsale.com"
            }
        return templates.TemplateResponse("dashboard.html", {
            "request": request, 
            "user": user
        })
        
    except JWTError:
        return RedirectResponse(url="/login")

@app.get("/logout")
async def logout():
    """تسجيل الخروج"""
    response = RedirectResponse(url="/login")
    response.delete_cookie("access_token")
    return response

if __name__ == "__main__":
    import os
    port = int(os.environ.get("PORT", 8000))
    uvicorn.run("main:app", host="0.0.0.0", port=port, reload=True)