$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName  = $env:ChocolateyPackageName

  url          = 'https://download2.gridtracker.org/GridTracker2-2.261130.0-setup.exe'
  checksum     = 'c1adc6c02e7e8d64adea751bc389e9bf7faf5c15c8a1ece42318252bc4ff1cc5'
  checksumType = 'sha256'

  silentArgs   = '/S'
}

Install-ChocolateyPackage @packageArgs
