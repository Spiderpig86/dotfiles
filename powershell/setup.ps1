# The complete setup file for the Powershell envrionment.
# The only thing that it does not do is install the NerdFont.
# Please install Caskaydia Cove NerdFont in https://github.com/ryanoasis/nerd-fonts > Releases

# Install oh-my-posh (standalone exe; replaces the old oh-my-posh module and posh-git for the prompt)
# Restart the terminal afterwards so oh-my-posh is on PATH and POSH_THEMES_PATH is set.
winget install JanDeDobbeleer.OhMyPosh

# Install Terminal Icons (loaded lazily by profile.ps1 on the first ls / dir)
Install-Module -Name Terminal-Icons -Repository PSGallery -Scope CurrentUser

# Install PSReadLine (Autocomplete)
Install-Module -Name PSReadLine -Scope CurrentUser -Force -SkipPublisherCheck

# Copy the profile and the prompt theme into both the PowerShell 7 and Windows PowerShell 5.1 profile folders.
# paradox-dracula.omp.json uses ANSI color names, so it follows the terminal's Dracula color scheme.
# profile.ps1 loads the theme from its own folder ($PSScriptRoot), so the two files must stay side by side.
# (PowerShell 7 ships its own PSReadLine, so the Install-Module above only matters for Windows PowerShell 5.1.)
$documents = [Environment]::GetFolderPath('MyDocuments')
foreach ($dir in 'PowerShell', 'WindowsPowerShell') {
    $profileDir = Join-Path $documents $dir
    New-Item -ItemType Directory -Force $profileDir | Out-Null
    Copy-Item "$PSScriptRoot\profile.ps1" "$profileDir\Microsoft.PowerShell_profile.ps1" -Force
    Copy-Item "$PSScriptRoot\paradox-dracula.omp.json" "$profileDir\paradox-dracula.omp.json" -Force
}

# Optional: posh-git, only needed for git tab-completion (adds ~0.7s to startup, so it is not imported by the profile)
# Install-Module posh-git -Scope CurrentUser -Force
