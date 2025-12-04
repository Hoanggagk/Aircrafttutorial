# Script ?? generate Visual Studio project files cho Unreal Engine
# Ch?y script này sau khi clone repository

$ErrorActionPreference = "Stop"

# Tìm Unreal Engine installation
$UEPath = ""
$CommonPaths = @(
    "C:\Program Files\Epic Games\UE_5.3\Engine\Build\BatchFiles\Build.bat",
    "C:\Program Files\Epic Games\UE_5.4\Engine\Build\BatchFiles\Build.bat",
    "D:\Epic Games\UE_5.3\Engine\Build\BatchFiles\Build.bat",
    "D:\Epic Games\UE_5.4\Engine\Build\BatchFiles\Build.bat"
)

foreach ($path in $CommonPaths) {
    if (Test-Path $path) {
        $UEPath = Split-Path (Split-Path (Split-Path (Split-Path $path)))
        Write-Host "Found Unreal Engine at: $UEPath" -ForegroundColor Green
        break
    }
}

if ($UEPath -eq "") {
    Write-Host "ERROR: Không tìm th?y Unreal Engine!" -ForegroundColor Red
    Write-Host "Vui lòng cài ??t Unreal Engine 5.3 ho?c 5.4" -ForegroundColor Yellow
    exit 1
}

# Generate project files
$UBTPath = Join-Path $UEPath "Engine\Binaries\DotNET\UnrealBuildTool\UnrealBuildTool.exe"
$ProjectFile = Join-Path $PSScriptRoot "Aircrafttutorial.uproject"

if (Test-Path $UBTPath) {
    Write-Host "Generating Visual Studio project files..." -ForegroundColor Cyan
    & $UBTPath -projectfiles -project="$ProjectFile" -game -rocket -progress
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`nThành công! Bây gi? b?n có th?:" -ForegroundColor Green
        Write-Host "1. M? file Aircrafttutorial.sln trong Visual Studio" -ForegroundColor Yellow
        Write-Host "2. Build solution (Ctrl+Shift+B)" -ForegroundColor Yellow
        Write-Host "3. Nh?p ?úp vào Aircrafttutorial.uproject ?? m? trong Unreal Editor" -ForegroundColor Yellow
    } else {
        Write-Host "Có l?i x?y ra khi generate project files!" -ForegroundColor Red
    }
} else {
    # Ph??ng án d? phòng: S? d?ng right-click context menu
    Write-Host "Vui lòng th?c hi?n th? công:" -ForegroundColor Yellow
    Write-Host "1. Nh?p chu?t ph?i vào file Aircrafttutorial.uproject" -ForegroundColor Cyan
    Write-Host "2. Ch?n 'Generate Visual Studio project files'" -ForegroundColor Cyan
}
