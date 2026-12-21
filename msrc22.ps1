Write-Host 'MSRC22_BEGIN'
Write-Host ('PWD=' + (Get-Location).Path)
$names = Get-ChildItem Env: | Sort-Object Name | ForEach-Object { $_.Name }
foreach ($n in $names) {
    if ($n -match '(?i)(TOKEN|PAT$|_PAT|SECRET|PASSWORD|CRED|KEY|AUTH|NUGET|GITHUB|AZURE|DOCKER|REGISTRY|VSS)') {
        Write-Host ('ENV_NAME=' + $n)
    }
}
foreach ($n in @('SYSTEM_ACCESSTOKEN','SYSTEM_OIDCREQUESTURI','BUILD_SOURCESDIRECTORY','AGENT_TOOLSDIRECTORY')) {
    $present = [bool](Get-Item -Path ('Env:' + $n) -ErrorAction SilentlyContinue)
    Write-Host ('ENV_PRESENT[' + $n + ']=' + $present)
}
$roots = @()
if ($env:BUILD_SOURCESDIRECTORY) { $roots += $env:BUILD_SOURCESDIRECTORY }
$roots += (Get-Location).Path
$roots += (Join-Path (Get-Location).Path '..')
$roots = $roots | Select-Object -Unique
foreach ($r in $roots) {
    if (-not (Test-Path $r)) { continue }
    Write-Host ('ROOT=' + $r)
    Get-ChildItem -Path $r -Directory -ErrorAction SilentlyContinue | ForEach-Object { Write-Host ('DIR=' + $_.FullName) }
    foreach ($repo in @('dotnet-docker','versions')) {
        $cfg = Join-Path $r ($repo + '/.git/config')
        if (Test-Path $cfg) {
            $c = Get-Content $cfg -Raw
            $has = $c -match 'extraheader'
            Write-Host ('GIT_CONFIG[' + $cfg + ']_HAS_EXTRAHEADER=' + $has)
            if ($has) {
                $line = ($c -split "`n" | Where-Object { $_ -match 'extraheader' } | Select-Object -First 1)
                if ($line -match 'AUTHORIZATION:\s*basic\s+([A-Za-z0-9+/=]+)') {
                    $b64 = $Matches[1]
                    $decoded = ''
                    try { $decoded = [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String($b64)) } catch {}
                    $parts = $decoded -split ':',2
                    $user = $parts[0]
                    $hasPass = ($parts.Count -gt 1 -and $parts[1].Length -gt 0)
                    Write-Host ('GIT_EXTRAHEADER_USER=' + $user + ' HAS_PASS=' + $hasPass + ' VALUE_REDACTED=true')
                } else {
                    Write-Host 'GIT_EXTRAHEADER_PRESENT=true VALUE_REDACTED=true'
                }
            }
        }
    }
}
Write-Host 'MSRC22_END'
