$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName  = $env:ChocolateyPackageName

  url          = 'https://download2.gridtracker.org/GridTracker2-2.261211.0-setup.exe'
  checksum     = 'a8bd6d3ca06cf158e589d56d401e07d888ac61a21c67d363aa8ebf308ec93b0b'
  checksumType = 'sha256'

  silentArgs   = '/S'
}

Install-ChocolateyPackage @packageArgs
