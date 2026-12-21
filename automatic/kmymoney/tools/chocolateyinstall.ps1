$ErrorActionPreference = 'Stop'
$packageName= 'kmymoney'

$packageArgs = @{
  packageName    = $packageName    
  url64          = 'https://cdn.kde.org/ci-builds/office/kmymoney/5.2/windows/kmymoney-5.2-6381-windows-cl-msvc2026-x86_64.exe'  

  checksumType   = 'sha256'
  checksum64     = '539d7755fd987b930973ce716943d44796efc0dee8ad2fb15c39db999750234e'
  checksumType64 = 'sha256'
  
  silentArgs     = '/S'
}

Install-ChocolateyPackage @packageArgs
