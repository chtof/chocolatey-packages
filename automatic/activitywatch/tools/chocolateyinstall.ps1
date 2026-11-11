$ErrorActionPreference = 'Stop';

# Package versions up to 0.14.3 unzipped ActivityWatch into the package folder and
# added an all-users startup shortcut pointing there. Remove that shortcut so
# Windows no longer tries to start ActivityWatch from the old location.
$legacyShortcut = Join-Path ([Environment]::GetFolderPath('CommonStartup')) 'aw-qt.lnk'
if (Test-Path $legacyShortcut) {
  Remove-Item $legacyShortcut -Force -ErrorAction Continue
}

# The installer supports both scopes: all users when elevated, otherwise the current user.
$scope = if (Test-ProcessAdminRights) { '/ALLUSERS' } else { '/CURRENTUSER' }

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/ActivityWatch/activitywatch/releases/download/v0.14.3/activitywatch-v0.14.3-windows-x86_64-setup.exe'
  checksum64     = '6ce8b3d3b0e5a143047d56489c56423d234b90a41681f3a42724902a7e9653c1'
  checksumType64 = 'sha256'
  # The installer's Restart Manager closes any running ActivityWatch processes
  # that hold files it needs to replace.
  silentArgs     = "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP- $scope"
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
