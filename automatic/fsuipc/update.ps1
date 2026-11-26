import-module au

[Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12

function global:au_BeforeUpdate { Get-RemoteFiles -NoSuffix -Purge }

function global:au_GetLatest {
    $releases       = 'https://fsuipc.com/downloadspage/'
    $regexVersion  = 'FSUIPC\d+ v(?<Version>(?<MajorVersion>\d)[\d\.]+)'

    $download_page = Invoke-WebRequest -Uri $releases -UseBasicParsing	
    $download_page.Content -match $regexVersion | Out-Null

    $majorVersion   = $matches.majorVersion
    $version        = $matches.Version
    
    return @{
        Version = $matches.Version
        URL64   = 'https://fsuipc.com/download/Install_FSUIPC' + $matches.majorVersion + '.zip'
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
          "(?i)(^\s*fileFullPath\s*=\s*`"[$]toolsDir\\)(.*)`"" = "`$1$($Latest.FileName32)`""          
        }
    }
}

if ($MyInvocation.InvocationName -ne '.') { # run the update only if script is not sourced
    update -ChecksumFor none
}