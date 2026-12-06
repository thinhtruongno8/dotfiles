if (-not (Get-Command fzf -ErrorAction SilentlyContinue)) {
    Write-Error "fzf not found. Exited."
    return
}

$candidate = tt | fzf

if ([string]::IsNullOrWhiteSpace($candidate)) {
    Write-Error "No project selected."
    return
}

$name = Split-Path -Leaf $candidate

if (-not (zellij ls 2>$null | Select-String -SimpleMatch -Quiet $name)) {
    Set-Location $candidate
    zellij attach --create-background $name
    Write-Host "Created `"$name`" session"
}

if ([string]::IsNullOrEmpty($env:ZELLIJ)) {
    Write-Host "Attaching to `"$name`" session."
    zellij attach $name
}
else {
    Write-Host "Switching to `"$name`" session."
    zellij action switch-session $name
}
