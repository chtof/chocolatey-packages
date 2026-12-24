$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName

  url           = 'https://www.radiantviewer.com/files/RadiAnt-2026.2.1-Setup.exe'
  checksum      = 'a47c142f13034043e3074eb7c9957f49e564261996e3fb564387efddd2d84e20'
  checksumType  = 'sha256'

  silentArgs    = "/S"
}

Install-ChocolateyPackage @packageArgs
