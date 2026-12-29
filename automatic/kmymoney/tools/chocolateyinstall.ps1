$ErrorActionPreference = 'Stop'
$packageName= 'kmymoney'

$packageArgs = @{
  packageName    = $packageName    
  url64          = 'https://cdn.kde.org/ci-builds/office/kmymoney/5.2/windows/kmymoney-5.2-6416-windows-cl-msvc2026-x86_64.exe'  

  checksumType   = 'sha256'
  checksum64     = '9c403da07b908fb87ad6f9bf9a8c7cafd4411109f71dada5c73716a34a98ce92'
  checksumType64 = 'sha256'
  
  silentArgs     = '/S'
}

Install-ChocolateyPackage @packageArgs
