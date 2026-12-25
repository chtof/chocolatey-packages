$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName  = $env:ChocolateyPackageName

  url          = 'https://download2.gridtracker.org/GridTracker2-2.261224.1-setup.exe'
  checksum     = 'c1da7e1700ef1ad0ee4acb9975e405e1194bcab226759a4eed1ea20a65ac3914'
  checksumType = 'sha256'

  silentArgs   = '/S'
}

Install-ChocolateyPackage @packageArgs
