# 🚀 Complete Deployment Guide

## Local Development in VS Code

### Setup
1. Extract ZIP
2. Open in VS Code
3. Create virtual environment:
   ```bash
   python -m venv venv
   .\venv\Scripts\activate  # Windows
   source venv/bin/activate    # Mac/Linux
   ```
4. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
5. Run:
   ```bash
   python main.py
   ```
6. Open: http://localhost:8080/static/index.html

## Google Cloud Deployment

### Prerequisites
- Google Cloud account
- gcloud CLI installed

### Deploy
```bash
# Windows
.\deploy-to-gcp.ps1 YOUR_PROJECT_ID

# Mac/Linux
chmod +x deploy-to-gcp.sh
./deploy-to-gcp.sh YOUR_PROJECT_ID
```

Get public URL like: `https://resume-screener-api-xxxxx.run.app`

## Features
- ✅ Upload PDF resumes
- ✅ Create job postings
- ✅ Real-time screening via WebSocket
- ✅ Visual skill matching
- ✅ Explainable AI

## Tech Stack
- FastAPI + WebSocket
- TF-IDF matching (no PyTorch)
- spaCy NLP
- Docker + Cloud Run

**Ready in 20 minutes!** 🚀
