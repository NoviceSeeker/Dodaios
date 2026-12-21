# Dodaios Türkçe kurulumu
#
# Resmî Dodaios kurulum programını (install/install.ps1) NoviceSeeker/Dodaios deposunun
# "turkce" dalı için çalıştırır. Ek olarak:
#   - Uygulama güncellemelerini resmî İngilizce sürüm yerine bu çataldan bekler
#     (JARVIS_OFFICIAL_REPO_SLUG kullanıcı ortam değişkeni).
#   - Dodaios'un desteklediği bir Python (3.11-3.14) bulur ve kuruluma verir. Resmî kurulum
#     3.15'i de kabul ediyor ama Dodaios paketi 3.15'te kurulamıyor.
#
# Kullanım: Dodaios-Turkce-Kurulum.cmd dosyasına çift tıklayın (bu dosyayı o indirir).
# Ek parametreler resmî kuruluma aynen iletilir (ör. --dry-run, --no-launch).

$ErrorActionPreference = 'Stop'
$Repo   = 'NoviceSeeker/Dodaios'
$Branch = 'turkce'

function Get-PythonVersion([string]$exe) {
    try {
        $v = & $exe -c "import sys; print('%d.%d' % sys.version_info[:2])" 2>$null
        if ($LASTEXITCODE -eq 0 -and $v -match '^3\.(\d+)$') { return [int]$Matches[1] }
    } catch {}
    return $null
}

function Find-CompatiblePython {
    # A probe that finds nothing writes to stderr; Windows PowerShell 5.1 turns that into a
    # terminating error under 'Stop', so the search runs with 'Continue' (this scope only).
    $ErrorActionPreference = 'Continue'
    $candidates = @()
    if ($env:JARVIS_PYTHON) { $candidates += $env:JARVIS_PYTHON }
    $py = Get-Command py -ErrorAction SilentlyContinue
    if ($py) {
        foreach ($line in (& $py.Source -0p 2>$null)) {
            if ($line -match '(?<path>[A-Za-z]:\\.+?python\.exe)\s*$') { $candidates += $Matches['path'] }
        }
    }
    foreach ($name in 'python3.14', 'python3.13', 'python3.12', 'python3.11', 'python') {
        $c = Get-Command $name -ErrorAction SilentlyContinue
        if ($c) { $candidates += $c.Source }
    }
    $uv = Get-Command uv -ErrorAction SilentlyContinue
    if ($uv) {
        foreach ($ver in '3.13', '3.12', '3.14', '3.11') {
            $p = & $uv.Source python find $ver 2>$null
            if ($LASTEXITCODE -eq 0 -and $p) { $candidates += $p.Trim() }
        }
    }
    foreach ($c in ($candidates | Select-Object -Unique)) {
        if (-not (Test-Path $c)) { continue }
        $minor = Get-PythonVersion $c
        if ($minor -ge 11 -and $minor -le 14) { return $c }
    }
    return $null
}

Write-Host ''
Write-Host '  Uygun Python aranıyor (3.11 - 3.14)...'
$python = Find-CompatiblePython
if ($python) {
    $env:JARVIS_PYTHON = $python
    Write-Host "  Kullanılacak Python: $python"
} else {
    Write-Warning ('Dodaios''un desteklediği bir Python (3.11-3.14) bulunamadı. ' +
        'Python 3.13 kurun: winget install Python.Python.3.13  - sonra bu dosyayı tekrar çalıştırın.')
    exit 2
}

$env:JARVIS_INSTALL_REPO = "https://github.com/$Repo.git"
$env:JARVIS_INSTALL_REF  = $Branch
$env:JARVIS_OFFICIAL_REPO_SLUG = $Repo
if (-not ($args -contains '--dry-run')) {
    [Environment]::SetEnvironmentVariable('JARVIS_OFFICIAL_REPO_SLUG', $Repo, 'User')
}

$installer = Join-Path $env:TEMP 'dodaios-turkce-install.ps1'
Write-Host "  Resmî kurulum programı indiriliyor ($Repo, dal: $Branch)..."
Invoke-WebRequest -UseBasicParsing -Uri "https://raw.githubusercontent.com/$Repo/$Branch/install/install.ps1" -OutFile $installer

& powershell -NoProfile -ExecutionPolicy Bypass -File $installer @args
exit $LASTEXITCODE
