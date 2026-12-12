$ErrorActionPreference = 'Stop'
$packageName= 'kmymoney'

$packageArgs = @{
  packageName    = $packageName    
  url64          = 'https://cdn.kde.org/ci-builds/office/kmymoney/5.2/windows/kmymoney-5.2-6322-windows-cl-msvc2026-x86_64.exe'  

  checksumType   = 'sha256'
  checksum64     = '30a9feebfe44e62b03ab1516b6f877bb651de1fa63ba9dbd0bd6cb85d1f51687'
  checksumType64 = 'sha256'
  
  silentArgs     = '/S'
}

Install-ChocolateyPackage @packageArgs
