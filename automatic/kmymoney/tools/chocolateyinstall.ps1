$ErrorActionPreference = 'Stop'
$packageName= 'kmymoney'

$packageArgs = @{
  packageName    = $packageName    
  url64          = 'https://cdn.kde.org/ci-builds/office/kmymoney/5.2/windows/kmymoney-5.2-6341-windows-cl-msvc2026-x86_64.exe'  

  checksumType   = 'sha256'
  checksum64     = 'd2144db23d8cd18de2456b627900f30aaa77fbebccd69be51a9f56149849e263'
  checksumType64 = 'sha256'
  
  silentArgs     = '/S'
}

Install-ChocolateyPackage @packageArgs
