$ErrorActionPreference = 'Stop'
$packageName= 'kmymoney'

$packageArgs = @{
  packageName    = $packageName    
  url64          = 'https://cdn.kde.org/ci-builds/office/kmymoney/5.2/windows/kmymoney-5.2-6331-windows-cl-msvc2026-x86_64.exe'  

  checksumType   = 'sha256'
  checksum64     = '0339d2dd31f77d84b02b218f332440582a28eb5798602e49af68a3dbfcce5ad2'
  checksumType64 = 'sha256'
  
  silentArgs     = '/S'
}

Install-ChocolateyPackage @packageArgs
