$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName  = $env:ChocolateyPackageName

  url          = 'https://cdn.iobit.com/dl/advanced-systemcare-setup.exe'
  checksum     = '54d4ff0fbe09c3b8eb6b332567ddf5e5a275f0451c4f74f1e79ff752c7a5b8b393eb69af9762df682668d32398d72f17630dd470bc950382b3bd11567b99774b'
  checksumType = 'sha512'

  silentArgs   = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
}

Install-ChocolateyPackage @packageArgs
