# Windows PowerShell 5.1 only: PowerShell 7 already searches its own Documents\PowerShell\Modules
if ($PSVersionTable.PSEdition -eq 'Desktop') {
    $env:PSModulePath = $env:PSModulePath + ";" + (Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'WindowsPowerShell\Modules')
}

# Use UTF-8
[console]::InputEncoding = [console]::OutputEncoding = New-Object System.Text.UTF8Encoding

###################################
# Oh My Posh (standalone exe, replaces the old oh-my-posh v2 module + posh-git prompt)
###################################

# Custom Paradox variant that uses ANSI color names (not hex) so it follows the terminal's Dracula color scheme
oh-my-posh init pwsh --config (Join-Path $PSScriptRoot 'paradox-dracula.omp.json') | Invoke-Expression

###################################
# Terminal Icons (lazy: loaded the first time you run ls / dir)
###################################

function Import-TerminalIconsOnce {
    if (-not (Get-Module Terminal-Icons)) {
        Import-Module Terminal-Icons -Global
    }
}

foreach ($a in 'ls', 'dir') {
    if (Test-Path "Alias:$a") { Remove-Item "Alias:$a" -Force }
}

function ls {
    Import-TerminalIconsOnce
    Get-ChildItem @args
}

function dir {
    Import-TerminalIconsOnce
    Get-ChildItem @args
}

###################################
# PSReadLine
###################################

Set-PSReadLineKeyHandler -Chord 'Ctrl+d' -Function DeleteChar
Set-PSReadLineKeyHandler -Key Tab -Function Complete
Set-PSReadLineOption -PredictionSource History

###################################
# Git
###################################

If (Test-Path Alias:gc) {del alias:gc -Force}
If (Test-Path Alias:gl) {del alias:gl -Force}

function g {
    git $args
}

function ga {
    git add $args
}

function gaa {
    git add . $args
}

function gb {
    git branch $args
}

function gcm {
    git commit -m $args
}

function gca {
    git commit --amend
}

function glog {
    git log
}

function gph {
    git push $args
}

# Rebase only, merges are too messy :)
function gpl {
    git pull --rebase
}

function gs {
    git show
}

function gst {
    git status
}

###################################
# Functions
###################################
function reload-profile {
    & $profile
}

function source() {
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
}

# I miss using && in *nix systems
function aa() {
    if($?) {
        $command = [string]::join(' ', $args[1..99])
        & $args[0] $command
    }
}

function gitta() {
	$env:DEV=$true;
	node 'D:\Users\slim1\Documents\Github Projects\gittr\dist\index.js' $args
}
