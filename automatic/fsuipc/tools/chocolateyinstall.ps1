$ErrorActionPreference = 'Stop';
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir

    url            = 'https://fsuipc.com/download/Install_FSUIPC7.zip'
    checksum       = '39EC3FABF2B946EAF372E9946132E044F44769495DFC510F58AB08C6C0CCC8EE'
    checksumType   = 'sha256'
}
Install-ChocolateyZipPackage @packageArgs

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName  
  file64    = (Get-ChildItem -Recurse -Filter "Install_FSUIPC*.exe" $toolsDir).fullname
  silentArgs    = '/S'
}
Install-ChocolateyInstallPackage @packageArgs