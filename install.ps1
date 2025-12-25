param([string]$key)

# Validate key
if ($key -ne "VALID_KEY_HERE") {
    Write-Error "Invalid key"
    exit 1
}

# Download cracked software
$url = "https://your-server.com/software.exe"
$output = "$env:TEMP\cracked.exe"
Invoke-WebRequest -Uri $url -OutFile $output

# Install software
Start-Process -FilePath $output -ArgumentList "/silent" -Wait

# Create shortcut
$shortcut = "$env:Desktop\Cracked Software.lnk"
$shell = New-Object -ComObject WScript.Shell
$shortcut = $shell.CreateShortcut($shortcut)
$shortcut.TargetPath = "C:\Program Files\Cracked Software\app.exe"
$shortcut.Save()