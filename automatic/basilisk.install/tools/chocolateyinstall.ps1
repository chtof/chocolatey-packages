$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
    
  url            = 'https://dl.basilisk-browser.org/basilisk-20261218215430.win32.installer.exe'
  checksum       = '4961e52f8844c8900ef9abba87824c91dc4365433a3138b230b17a0f48f86133'
  checksumType   = 'sha256'

  url64          = 'https://dl.basilisk-browser.org/basilisk-20261218230007.win64.installer.exe'
  checksum64     = '3648f5b545003380eed12c5164905ecb4eeeecbcf4984fe35a0f130ec8939a95'
  checksumType64 = 'sha256'

  silentArgs     = "/S"
}

Install-ChocolateyPackage @packageArgs
