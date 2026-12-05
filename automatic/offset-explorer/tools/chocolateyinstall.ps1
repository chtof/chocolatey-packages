$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName

  url64bit       = 'https://www.kafkatool.com/download4/offsetexplorer_64bit.exe'
  checksum64     = '7a78cdc956373b8ccef8e8020e1fb378080b65f1d4b48c9fb9e0a5c6b30ccec1'
  checksumType64 = 'sha256'

  silentArgs     = '-q'
}

Install-ChocolateyPackage @packageArgs
