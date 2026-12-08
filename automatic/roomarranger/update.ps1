import-module au

function global:au_BeforeUpdate { Get-RemoteFiles -NoSuffix -Purge }

function global:au_GetLatest {
  #$releases = 'http://www.roomarranger.com/whatsnew.txt'
  #$regex = 'version (?<Version>[\d\.]+) \('

  $releases = 'https://www.roomarranger.com'
  $regex = '<span id="dlbox_verno">(?<Version>[\d\.]+)</span>'
  

  $download_page = (Invoke-WebRequest -Uri $releases -UseBasicParsing)
  $download_page -match $regex | Out-Null
  $version = $matches.Version
  If ($version -match '^[\d]+$') {
    $version = $version -Replace '^([\d]+)$', '$1.0'
  }

  $regex = '"downloadUrl": "(?<url64>https://.*/rooarr[\d]+(_64bit)?.exe)"'
  $download_page -match $regex | Out-Null


  return @{
      Version = $version
      URL64   = $matches.url64      
    }
}

function global:au_SearchReplace {
    @{
        "legal\VERIFICATION.txt"  = @{            
            "(?i)(x64: ).*"             = "`${1}$($Latest.URL64)"            
            "(?i)(checksum type:\s+).*" = "`${1}$($Latest.ChecksumType64)"            
            "(?i)(checksum64:).*"       = "`${1} $($Latest.Checksum64)"
        }

        "tools\chocolateyinstall.ps1" = @{          
          "(?i)(^\s*file64\s*=\s*`"[$]toolsDir\\)(.*)`"" = "`$1$($Latest.FileName64)`""
        }
    }
}

update -ChecksumFor none