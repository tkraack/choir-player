@echo off
powershell -NoProfile -Command "$files = Get-ChildItem -Path 'mp3\*.mp3' | Select-Object -ExpandProperty Name; 'window.TRACK_FILES = ' + ($files | ConvertTo-Json -Compress) + ';' | Set-Content -Path 'tracks.js' -Encoding UTF8"
echo Track list updated! You can now drag the choir-player folder onto Netlify.
pause