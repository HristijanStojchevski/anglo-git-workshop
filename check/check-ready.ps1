# Readiness check for the Anglo American "GitHub for Developers" workshop (Windows PowerShell 5.1+ or PowerShell 7).
# Run:  powershell -ExecutionPolicy Bypass -File check-ready.ps1
# Or paste the whole file into a PowerShell window.
$ErrorActionPreference = 'Continue'
$results = New-Object System.Collections.Generic.List[object]
function Add-Result($name, $state, $detail) { $results.Add([pscustomobject]@{ Check = $name; Result = $state; Detail = $detail }) }

# 1. Git installed and recent
$gitVer = $null
try { $gitVer = (git --version) 2>$null } catch {}
if (-not $gitVer) {
  Add-Result 'Git installed' 'FAIL' 'Install Git for Windows from https://git-scm.com/download/win, then reopen PowerShell.'
} else {
  $v = [version](($gitVer -replace '[^\d\.]', ' ').Trim().Split(' ')[0] -replace '\.$', '')
  if ($v -ge [version]'2.40') { Add-Result 'Git installed' 'PASS' $gitVer }
  else { Add-Result 'Git installed' 'WARN' "$gitVer is old. Please update to 2.40 or later (git-scm.com)." }
}

# 2. Identity
if ($gitVer) {
  $name = git config --global user.name; $mail = git config --global user.email
  if ($name -and $mail) { Add-Result 'Git identity' 'PASS' "$name <$mail>" }
  else { Add-Result 'Git identity' 'WARN' 'Not set yet. We do this together in class, or now: git config --global user.name "Your Name"; git config --global user.email "you@example.com"' }
}

# 3. Network: github.com over HTTPS
foreach ($h in 'github.com', 'api.github.com', 'raw.githubusercontent.com', 'octodex.github.com') {
  try {
    $r = Invoke-WebRequest "https://$h" -UseBasicParsing -TimeoutSec 15 -Method Head -ErrorAction Stop
    Add-Result "Reach $h" 'PASS' "HTTP $($r.StatusCode)"
  } catch {
    $code = $_.Exception.Response.StatusCode.value__
    if ($code) { Add-Result "Reach $h" 'PASS' "HTTP $code (reachable)" }
    else { Add-Result "Reach $h" 'FAIL' "Blocked or proxy needed: $($_.Exception.Message)" }
  }
}

# 4. Proxy hint
$proxy = git config --global http.proxy 2>$null
$sysProxy = ([System.Net.WebRequest]::GetSystemWebProxy()).GetProxy('https://github.com')
if ($proxy) { Add-Result 'Git proxy' 'INFO' "git http.proxy = $proxy" }
elseif ($sysProxy -and $sysProxy.Host -ne 'github.com') { Add-Result 'Git proxy' 'WARN' "Windows uses proxy $($sysProxy.Authority) but Git has none. If the clone below fails, run: git config --global http.proxy http://$($sysProxy.Authority)" }

# 5. Clone over HTTPS
if ($gitVer) {
  $tmp = Join-Path ([IO.Path]::GetTempPath()) ("ghcheck-" + [guid]::NewGuid().ToString('N').Substring(0, 8))
  $out = git clone --depth 1 https://github.com/WernerRall147/anglo-git-workshop.git $tmp 2>&1
  if (Test-Path (Join-Path $tmp '.git')) { Add-Result 'git clone (HTTPS)' 'PASS' 'Cloned the class repo' ; Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue }
  else {
    $msg = (@($out | ForEach-Object { "$_" } | Where-Object { $_ -match 'fatal|error|unable|SSL|proxy' }) | Select-Object -First 2) -join ' '
    Add-Result 'git clone (HTTPS)' 'FAIL' $msg
  }
}

# 6. Credential helper (needed to push)
if ($gitVer) {
  $helper = git config --get credential.helper
  if ($helper) { Add-Result 'Credential helper' 'PASS' $helper }
  else { Add-Result 'Credential helper' 'WARN' 'None configured. Reinstall Git for Windows with the default "Git Credential Manager" option, so the first push opens a browser sign-in.' }
}

# 7. Editor
$vsc = Get-Command code -ErrorAction SilentlyContinue
if ($vsc) { Add-Result 'VS Code on PATH' 'PASS' $vsc.Source } else { Add-Result 'VS Code on PATH' 'INFO' 'Optional. Any text editor works; VS Code is recommended (code.visualstudio.com).' }

$results | Format-Table -AutoSize -Wrap
$fail = @($results | Where-Object Result -eq 'FAIL').Count
$warn = @($results | Where-Object Result -eq 'WARN').Count
if ($fail) { Write-Host "`nSomething failed  Share this screen with your IT team or a workshop helper." -ForegroundColor Red }
elseif ($warn) { Write-Host "`nSome warnings  You can join. Fix the warnings if you can." -ForegroundColor Yellow }
else { Write-Host "`nAll green  You're ready for the workshop." -ForegroundColor Green }
Write-Host 'Last step: sign in at https://github.com and confirm you can open https://github.com/WernerRall147/anglo-git-workshop'
