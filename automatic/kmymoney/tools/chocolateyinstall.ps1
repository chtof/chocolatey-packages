$ErrorActionPreference = 'Stop'
$packageName= 'kmymoney'

$packageArgs = @{
  packageName    = $packageName    
  url64          = 'https://cdn.kde.org/ci-builds/office/kmymoney/5.2/windows/kmymoney-5.2-6348-windows-cl-msvc2026-x86_64.exe'  

  checksumType   = 'sha256'
  checksum64     = 'fdddf1047f09f85dbd0766fa0455226488eb5ba6384a05b9539b0316f2274721'
  checksumType64 = 'sha256'
  
  silentArgs     = '/S'
}

Install-ChocolateyPackage @packageArgs
