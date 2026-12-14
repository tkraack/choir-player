@echo off
powershell -NoProfile -Command "$files = Get-ChildItem -Path 'mp3\*.mp3' | Select-Object -ExpandProperty Name; '// Updated: ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + [Environment]::NewLine + 'window.TRACK_FILES = ' + ($files | ConvertTo-Json -Compress) + ';' | Set-Content -Path 'tracks.js' -Encoding UTF8"
echo Track list updated! Check GitHub Desktop now.
pause