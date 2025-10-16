Param(
    [string]$InFile = "extensions.txt"
)

if (-not (Test-Path $InFile)) {
    Write-Error "$InFile not found. Run export-extensions.ps1 on the source machine first."
    exit 1
}

if (-not (Get-Command code -ErrorAction SilentlyContinue)) {
    Write-Error "'code' CLI not found. Ensure VS Code is installed and 'code' is on PATH."
    exit 1
}

$lines = Get-Content $InFile | Where-Object { $_ -and -not ($_ -match '^#') }
$count = 0
foreach ($line in $lines) {
    $id = $line -replace '@.*$',''
    Write-Output "Installing $id"
    code --install-extension $id -y 2>$null
    if ($LASTEXITCODE -ne 0) { Write-Warning "Failed to install $id" }
    $count++
}

Write-Output "Attempted to install $count extensions."
