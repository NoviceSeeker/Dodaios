# Türkçe Dodaios çatalını ana Dodaios sürümüyle günceller.
#
# Ne yapar:
#   1. GitHub'daki çatalın "main" dalını ana depo (Dodaios/Dodaios) ile eşitler.
#   2. Yerel kopyada "turkce" dalına ana sürümün yeni değişikliklerini birleştirir.
#   3. Çakışma yoksa "turkce" dalını GitHub'a gönderir.
#
# Çakışma olursa hiçbir şey göndermez, birleştirmeyi geri alır ve sizi uyarır.
# Kullanım (PowerShell'de, bu klasörün içindeyken):
#   powershell -ExecutionPolicy Bypass -File scripts\turkce-guncelle.ps1

$ErrorActionPreference = 'Stop'
Set-Location (Split-Path -Parent $PSScriptRoot)

$gh = (Get-Command gh -ErrorAction SilentlyContinue).Source
if (-not $gh) { $gh = 'C:\Program Files\GitHub CLI\gh.exe' }

$origin = (git remote get-url origin)
if ($origin -notmatch 'github\.com[:/](?<owner>[^/]+)/(?<repo>[^/.]+)') { throw "origin uzak deposu GitHub değil: $origin" }
$fork = "$($Matches.owner)/$($Matches.repo)"

if (-not (git remote | Select-String -SimpleMatch 'upstream')) {
    git remote add upstream https://github.com/Dodaios/Dodaios.git
}

if (git status --porcelain) { throw 'Kaydedilmemiş değişiklikler var. Önce onları commit edin veya geri alın.' }

Write-Host "1/3 GitHub'daki $fork main dalı ana sürümle eşitleniyor..."
& $gh repo sync $fork --branch main | Out-Host

Write-Host '2/3 Yeni değişiklikler turkce dalına birleştiriliyor...'
git fetch upstream main
git checkout turkce
git pull --ff-only origin turkce
git merge --no-edit upstream/main
if ($LASTEXITCODE -ne 0) {
    git merge --abort
    Write-Warning 'Çakışma çıktı; hiçbir şey gönderilmedi. Bu adımı Claude ile birlikte yapın.'
    exit 1
}

Write-Host '3/3 GitHub''a gönderiliyor...'
git push origin turkce
Write-Host 'Tamam: turkce dalı güncel.'
