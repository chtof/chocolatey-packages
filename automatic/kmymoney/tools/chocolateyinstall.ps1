$ErrorActionPreference = 'Stop'
$packageName= 'kmymoney'

$packageArgs = @{
  packageName    = $packageName    
  url64          = 'https://cdn.kde.org/ci-builds/office/kmymoney/5.2/windows/kmymoney-5.2-6359-windows-cl-msvc2026-x86_64.exe'  

  checksumType   = 'sha256'
  checksum64     = 'e6acca4407b49bbb301dccc92faeb3787812b0e89200eb8e72e0ae90c46532a8'
  checksumType64 = 'sha256'
  
  silentArgs     = '/S'
}

Install-ChocolateyPackage @packageArgs
