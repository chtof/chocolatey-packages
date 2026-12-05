$ErrorActionPreference = 'Stop';
$url      = 'http://rx4hx.qrz.ru/files/loghx/LogHX3Setup_build_784.exe'
$checksum = '384d808bdb881028be002b9d220329ed67b5eeb65cbdbdba1c6748a5114c9a88'

$url -match '.*/(?<File>.*\.(?<Extension>exe|zip))$' | Out-Null

If ($matches.Extension -eq "zip") {  
  $packageArgs = @{
    packageName   = $env:ChocolateyPackageName
    destination   = "$toolsDir"
    file          = "$toolsDir\$file"
  }

  Get-ChocolateyUnzip @packageArgs
  Remove-Item $packageArgs.file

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