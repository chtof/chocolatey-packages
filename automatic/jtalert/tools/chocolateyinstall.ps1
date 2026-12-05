$packageArgs = @{
  packageName  = $env:ChocolateyPackageName

  url          = 'https://dnl.hamapps.com/JTAlert/e1c339e017938e8c2285100ca065f33b'
  checksum     = '7164eb077ca5f84d96b761476777f5780b0c2f28c88e048d09b46c64c50c5295'
  checksumType = 'sha256'

  silentArgs   = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP- /components=""'
}

Install-ChocolateyPackage @packageArgs
