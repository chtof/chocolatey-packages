$ErrorActionPreference = 'Stop';
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url      = 'https://rx4hx.qrz.ru/files/loghx/LogHX3Setup_build_786.zip'
$checksum = '52bdd387bdfd052b77e4ba3cf51ab253abd27ddcaa7db874b6077b75dcce69f7'

$url -match '.*/(?<File>.*\.(?<Extension>exe|zip))$' | Out-Null

If ($matches.Extension -eq "zip") {  
  $packageArgs = @{
    packageName   = $env:ChocolateyPackageName
    url           = $url
    destination   = "$toolsDir"    
  }

  Install-ChocolateyZipPackage @packageArgs  

  $packageArgs = @{
    packageName   = $env:ChocolateyPackageName

    file          = (Get-ChildItem -Recurse -Filter 'LogHX3Setup_build_*.exe' $toolsDir).FullName
    silentArgs    = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  }

  Install-ChocolateyInstallPackage @packageArgs
} Else {
  $packageArgs = @{
  packageName   = $env:ChocolateyPackageName

  url           = $url
  checksum      = '384d808bdb881028be002b9d220329ed67b5eeb65cbdbdba1c6748a5114c9a88'
  checksumType  = 'sha256'

  silentArgs    = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  }

  Install-ChocolateyPackage @packageArgs
}
