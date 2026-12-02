$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName     = $env:ChocolateyPackageName
  
  url32           = 'https://slproweb.com/download/Win32OpenSSL-4_1_1.exe'  
  checksumType32  = 'sha512'
  checksum32      = '9839bb5a047255d67eedd6e678da47d6a5eb3cacccc4bf60a8da4a16d00c7d5cf3471f2f95af5822698b2aefed05b7e881ead097a6a4b19c123512b2a81be4ce'

  url64           = 'https://slproweb.com/download/Win64OpenSSL-4_1_1.exe'
  checksumType64  = 'sha512'
  checksum64      = '24d24cc156361add421eab1b9d5b4c1a5d25eb8f86303a8c5c319ddcc95daf7393b074e3c54fd0bfea8fe33897d3f319f12c8dcf43ffe911119a51d9c663a81b'
  silentArgs      = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
}

Install-ChocolateyPackage @packageArgs

$path = Get-AppInstallLocation OpenSSL-Win
Install-ChocolateyPath -PathToInstall "$path\bin" -PathType Machine
Install-ChocolateyEnvironmentVariable -VariableName OPENSSL_CONF -VariableValue "$path\bin\openssl.cfg"

Write-Warning "OPENSSL_CONF has been set to $path\bin\openssl.cfg"
