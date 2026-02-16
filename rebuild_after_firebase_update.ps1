# Rebuild script after updating google-services.json
# Run this after downloading the new google-services.json from Firebase Console

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Rebuilding Evently after Firebase Update" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Step 1: Flutter Clean..." -ForegroundColor Yellow
flutter clean

Write-Host ""
Write-Host "Step 2: Getting dependencies..." -ForegroundColor Yellow
flutter pub get

Write-Host ""
Write-Host "Step 3: Gradle Clean..." -ForegroundColor Yellow
cd android
.\gradlew clean
cd ..

Write-Host ""
Write-Host "Step 4: Building and running app..." -ForegroundColor Yellow
flutter run

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Done! App should be running now." -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green

