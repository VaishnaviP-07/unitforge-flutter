$ErrorActionPreference = 'Stop'
Set-Location (Split-Path -Parent $PSScriptRoot)
flutter --version
if ($LASTEXITCODE -ne 0) { throw 'Flutter SDK is required and must be on PATH.' }
$platforms = 'android,web'
if ($IsMacOS -or (Test-Path '/Applications/Xcode.app')) { $platforms = 'android,ios,web' }
flutter create --project-name unit_forge --org com.unitforge --platforms $platforms --no-pub .
if ($LASTEXITCODE -ne 0) { throw 'Platform generation failed.' }
flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'Dependency setup failed.' }
