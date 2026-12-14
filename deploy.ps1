# ============================================================
# deploy.ps1 — Deploy portofolio Ghuamisho ke Vercel
# Jalankan: .\deploy.ps1
# Jalankan production: .\deploy.ps1 -Prod
# ============================================================

param(
  [switch]$Prod
)

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "=== DEPLOY PORTOFOLIO GHUAMISHO ===" -ForegroundColor Cyan

# 1. Git commit otomatis
$status = git status --porcelain
if ($status) {
  $msg = Read-Host "Commit message (Enter = 'Update portofolio')"
  if (-not $msg) { $msg = "Update portofolio" }

  git add .
  git commit -m $msg
  Write-Host "✔ Committed: $msg" -ForegroundColor Green
} else {
  Write-Host "✔ Tidak ada perubahan baru untuk di-commit." -ForegroundColor Yellow
}

# 2. Push ke remote (jika ada)
$remote = git remote 2>&1
if ($remote -and $remote -notmatch "fatal") {
  git push
  Write-Host "✔ Pushed ke remote." -ForegroundColor Green
} else {
  Write-Host "  (Belum ada remote Git — lewati push)" -ForegroundColor DarkGray
}

# 3. Deploy ke Vercel
Write-Host ""
if ($Prod) {
  Write-Host "→ Deploy ke PRODUCTION..." -ForegroundColor Cyan
  npx vercel --prod
} else {
  Write-Host "→ Deploy ke Preview (tambahkan -Prod untuk production)..." -ForegroundColor Cyan
  npx vercel
}

Write-Host ""
Write-Host "=== SELESAI ===" -ForegroundColor Cyan
