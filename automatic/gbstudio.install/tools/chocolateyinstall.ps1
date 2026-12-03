$ErrorActionPreference = 'Stop';
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"  

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir

  url           = 'https://github.com//chrismaltby/gb-studio/releases/download/v4.3.3/gb-studio-windows-32bit-installer.zip'
  checksum      = 'e900b59f6cc68f0614f8573c92aa83d98d9a051c2ee9ca97bdf070c1f847e54d'
  checksumType  = 'sha256'
  
  url64         = 'https://github.com//chrismaltby/gb-studio/releases/download/v4.3.3/gb-studio-windows-64bit-installer.zip'
  checksum64    = 'f8dd4eb29983fc657c7817649345a871f6b8e1b0240852cf536ae906fca85e6a'
  checksumType64= 'sha256'
}
Install-ChocolateyZipPackage @packageArgs

$packageArgs = @{
  packageName = $env:ChocolateyPackageName  
  file        = (Get-ChildItem "$toolsDir\*\GB Studio-* Setup.exe").FullName
  silentArgs  = '--silent'
}
Install-ChocolateyInstallPackage @packageArgs
