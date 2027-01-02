$packageArgs = @{
  packageName  = $env:ChocolateyPackageName

  url          = 'https://dnl.hamapps.com/JTAlert/c10dd26c0f4551498a17745fa9b95b28'
  checksum     = 'a0abde31c00c60f5cd4309c386a28a8decca25d6d5a36280cc2199b4fd406109'
  checksumType = 'sha256'

  silentArgs   = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP- /components=""'
}

Install-ChocolateyPackage @packageArgs
