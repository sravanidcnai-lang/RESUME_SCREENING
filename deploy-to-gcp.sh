#!/bin/bash
set -e

PROJECT_ID="${1:-}"
if [ -z "$PROJECT_ID" ]; then
    read -p "Enter GCP Project ID: " PROJECT_ID
fi

echo ""
echo "=========================================================================="
echo "  🚀 Deploying to Google Cloud Run"
echo "=========================================================================="
echo ""

gcloud config set project $PROJECT_ID
gcloud services enable run.googleapis.com cloudbuild.googleapis.com

gcloud run deploy resume-screener-api \
    --source . \
    --region us-central1 \
    --platform managed \
    --allow-unauthenticated \
    --memory 1Gi \
    --cpu 1 \
    --timeout 300 \
    --max-instances 10

url=$(gcloud run services describe resume-screener-api --region us-central1 --format="value(status.url)")

echo ""
echo "✅ Live at: $url"
echo "📚 Docs: $url/docs"
echo "🎨 Web UI: $url/static/index.html"
