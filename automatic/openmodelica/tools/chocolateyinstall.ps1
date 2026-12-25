$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
    
  url64         = 'https://build.openmodelica.org/omc/builds/windows/releases/1.28/0/64bit/OpenModelica-v1.28.0-64bit.exe'
  checksum64    = 'd48e6526fc951391fce2523984656d6aede7d162eb71c7da5ec8c005c2a9d3bb'
  checksumType64= 'sha256'
  
  silentArgs	= '/S'
}

Install-ChocolateyPackage @packageArgs
