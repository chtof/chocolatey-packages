$ErrorActionPreference = 'Stop'
$packageName= 'kmymoney'

$packageArgs = @{
  packageName    = $packageName    
  url64          = 'https://cdn.kde.org/ci-builds/office/kmymoney/5.2/windows/kmymoney-5.2-6353-windows-cl-msvc2026-x86_64.exe'  

  checksumType   = 'sha256'
  checksum64     = '6912510f811efa588ce8b25db74e0ac93f1fa7e511d49f07776c643d6a1828df'
  checksumType64 = 'sha256'
  
  silentArgs     = '/S'
}

Install-ChocolateyPackage @packageArgs
