param([string]$ProjectId)

if ([string]::IsNullOrEmpty($ProjectId)) {
    $ProjectId = Read-Host "Enter your GCP Project ID"
}

Write-Host ""
Write-Host "==========================================================================" -ForegroundColor Cyan
Write-Host "  🚀 Deploying to Google Cloud Run" -ForegroundColor Green
Write-Host "==========================================================================" -ForegroundColor Cyan
Write-Host ""

gcloud config set project $ProjectId
gcloud services enable run.googleapis.com cloudbuild.googleapis.com

gcloud run deploy resume-screener-api `
    --source . `
    --region us-central1 `
    --platform managed `
    --allow-unauthenticated `
    --memory 1Gi `
    --cpu 1 `
    --timeout 300 `
    --max-instances 10

$url = gcloud run services describe resume-screener-api --region us-central1 --format="value(status.url)"

Write-Host ""
Write-Host "✅ Live at: $url" -ForegroundColor Green
Write-Host "📚 Docs: $url/docs" -ForegroundColor Cyan
Write-Host "🎨 Web UI: $url/static/index.html" -ForegroundColor Cyan
