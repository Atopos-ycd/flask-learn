# check-env.ps1 - environment self-check for the flask-learn project
# Usage:  powershell -ExecutionPolicy Bypass -File .\scripts\check-env.ps1
# Output: [PASS] / [FAIL] lines, FAIL includes a suggested fix command.

$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $PSScriptRoot
$venvPy = Join-Path $root '.venv\Scripts\python.exe'

$script:fail = 0
$script:pass = 0

function Test-Item {
    param(
        [string]$Name,
        [scriptblock]$Check,
        [string]$Fix
    )
    try {
        $detail = & $Check 2>&1
        if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne $null) { throw "exit=$LASTEXITCODE" }
        if (-not $detail) { throw 'empty result' }
        Write-Host ("[PASS] {0,-22} {1}" -f $Name, ($detail -join ' | ')) -ForegroundColor Green
        $script:pass++
    }
    catch {
        $msg = ($_ | Out-String).Trim() -replace '\s+', ' '
        Write-Host ("[FAIL] {0,-22} {1}" -f $Name, $msg) -ForegroundColor Red
        Write-Host ("       fix: {0}" -f $Fix) -ForegroundColor Yellow
        $script:fail++
    }
}

Write-Host ("Project: {0}" -f $root) -ForegroundColor Cyan
Write-Host ('-' * 78)

Test-Item 'Python 3.12' {
    & py -3.12 -c "import sys;print(sys.version.split()[0])"
} 'winget install Python.Python.3.12    # or re-run the py installer'

Test-Item 'venv exists' {
    if (-not (Test-Path $venvPy)) { throw 'missing .venv\Scripts\python.exe' }
    'ok'
} 'py -3.12 -m venv .venv'

Test-Item 'venv interpreter' {
    & $venvPy -c "import sys;print(sys.version.split()[0], sys.executable)"
} 'delete .venv and recreate: py -3.12 -m venv .venv'

Test-Item 'pip (venv)' {
    & $venvPy -m pip --version
} '.\.venv\Scripts\python.exe -m pip install --upgrade pip'

Test-Item 'Flask' {
    & $venvPy -c "import importlib.metadata as m;print(m.version('flask'))"
} '.\.venv\Scripts\python.exe -m pip install -r requirements.txt'

Test-Item 'requirements' {
    $r = & $venvPy -m pip install -r (Join-Path $root 'requirements.txt') --dry-run --quiet 2>&1
    if ($LASTEXITCODE -ne 0) { throw ($r -join ' ') }
    'all satisfied'
} '.\.venv\Scripts\python.exe -m pip install -r requirements.txt'

Test-Item 'Activate.ps1' {
    if (-not (Test-Path (Join-Path $root '.venv\Scripts\Activate.ps1'))) { throw 'missing' }
    'ok'
} 'py -3.12 -m venv .venv'

Test-Item 'ExecutionPolicy' {
    Get-ExecutionPolicy -Scope CurrentUser
} 'Set-ExecutionPolicy -Scope CurrentUser RemoteSigned'

Test-Item 'pip index-url' {
    $c = & $venvPy -m pip config list
    if (-not ($c -match 'index-url')) { throw 'not configured' }
    ($c | Select-String 'index-url').ToString()
} "pip config --user set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple"

Test-Item 'Git' {
    $g = (Get-Command git -ErrorAction SilentlyContinue).Source
    if (-not $g) { $g = 'C:\Program Files\Git\cmd\git.exe' }
    & $g --version
} 'open a NEW PowerShell window; if still missing, add C:\Program Files\Git\cmd to PATH'

Test-Item 'git user.name' {
    git config --global user.name
} 'git config --global user.name "Your Name"'

Test-Item 'git user.email' {
    git config --global user.email
} 'git config --global user.email "you@example.com"'

Test-Item 'git remote' {
    git -C $root remote get-url origin
} 'git -C . remote add origin https://github.com/<user>/flask-learn.git'

Test-Item 'repo in sync' {
    $s = (git -C $root status -sb | Out-String).Trim()
    if ($s -match 'ahead|behind') { throw $s }
    $s
} 'git push   (or   git pull --rebase)'

Write-Host ('-' * 78)
Write-Host ("PASS={0}  FAIL={1}" -f $pass, $fail) -ForegroundColor Cyan
if ($fail -gt 0) { exit 1 } else { exit 0 }
