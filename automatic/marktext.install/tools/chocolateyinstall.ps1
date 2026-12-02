$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName  = $env:ChocolateyPackageName

  url64        = 'https://github.com//marktext/marktext/releases/download/v0.24.0/marktext-win-x64-0.24.0-setup.exe'
  checksum64   = '5570fb9158e05c81ac7903ce5e8a8e9eac11b33ea0e834c9f10ba1fdfe3d8fec'
  checksumType = 'sha256'
  
  silentArgs   = "/S"
}

Install-ChocolateyPackage @packageArgs
