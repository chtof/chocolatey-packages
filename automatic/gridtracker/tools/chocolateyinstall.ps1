$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName  = $env:ChocolateyPackageName

  url          = 'https://download2.gridtracker.org/GridTracker2-2.261220.2-setup.exe'
  checksum     = '1658fe443dbf395532b5cfd38de698ee7a4945959af048f043fe8be0fff81fe9'
  checksumType = 'sha256'

  silentArgs   = '/S'
}

Install-ChocolateyPackage @packageArgs
