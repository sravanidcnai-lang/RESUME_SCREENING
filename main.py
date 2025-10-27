"""
AI-Powered Resume Screening API
Optimized for Google Cloud Platform deployment
"""
import uvicorn
import logging
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles
from app.core.config import settings
from app.core.logging import setup_logging
from app.api.routes import resume, websocket, health
from app.models.database import init_db

setup_logging()
logger = logging.getLogger(__name__)

app = FastAPI(
    title=settings.PROJECT_NAME,
    description="AI-Powered Resume Screening API with Real-Time Feedback",
    version=settings.VERSION,
    docs_url="/docs",
    redoc_url="/redoc"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.ALLOWED_ORIGINS,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

try:
    app.mount("/static", StaticFiles(directory="static"), name="static")
except:
    logger.warning("Static files directory not found")

app.include_router(health.router, prefix="/api/v1", tags=["Health"])
app.include_router(resume.router, prefix="/api/v1", tags=["Resume"])
app.include_router(websocket.router, prefix="/ws", tags=["WebSocket"])

@app.on_event("startup")
async def startup_event():
    init_db()
    logger.info(f"✅ {settings.PROJECT_NAME} started successfully!")
    logger.info(f"📚 API Docs: http://localhost:{settings.PORT}/docs")
    logger.info(f"🔌 WebSocket: ws://localhost:{settings.PORT}/ws/screening")

@app.on_event("shutdown")
async def shutdown_event():
    logger.info("Shutting down...")

if __name__ == "__main__":
    uvicorn.run(
        "main:app",
        host=settings.HOST,
        port=settings.PORT,
        reload=settings.DEBUG,
        log_level="info"
    )
