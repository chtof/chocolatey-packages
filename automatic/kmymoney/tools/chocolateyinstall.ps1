$ErrorActionPreference = 'Stop'
$packageName= 'kmymoney'

$packageArgs = @{
  packageName    = $packageName    
  url64          = 'https://cdn.kde.org/ci-builds/office/kmymoney/5.2/windows/kmymoney-5.2-6393-windows-cl-msvc2026-x86_64.exe'  

  checksumType   = 'sha256'
  checksum64     = 'c7e297bed8a62db81103711cc4b7c6a79adca637d41cc2241aa3ec1cec1118d7'
  checksumType64 = 'sha256'
  
  silentArgs     = '/S'
}

Install-ChocolateyPackage @packageArgs
