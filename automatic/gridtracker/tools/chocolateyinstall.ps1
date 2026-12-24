$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName  = $env:ChocolateyPackageName

  url          = 'https://download2.gridtracker.org/GridTracker2-2.261223.1-setup.exe'
  checksum     = '5b2bbae8a3cd4e46e4cd0849a1c799133fb564582f9489cad898740326483259'
  checksumType = 'sha256'

  silentArgs   = '/S'
}

Install-ChocolateyPackage @packageArgs
