'@echo off' > triage.bat
'cd /d "%~dp0"' >> triage.bat
'mkdir %COMPUTERNAME% 2>nul' >> triage.bat
'cd %COMPUTERNAME%' >> triage.bat
'echo Running Triage Automation, please wait' >> triage.bat

'echo %date% %time% > report.txt' >> triage.bat
'echo PC Name: %COMPUTERNAME% >> report.txt' >> triage.bat
'echo User: %USERDOMAIN%\%USERNAME% >> report.txt' >> triage.bat

'echo (Disk check and System files need Run as Administrator) >> report.txt' >> triage.bat
'ping -n 2 127.0.0.1 | find "TTL=" >nul && echo Own Network Stack: Accepted >> report.txt || echo Own Network Stack: Fail >> report.txt' >> triage.bat
'ping -n 2 192.168.1.1 | find "TTL=" >nul && echo Gateway: Accepted >> report.txt || echo Gateway: Fail >> report.txt' >> triage.bat
'ping -n 2 8.8.8.8 | find "TTL=" >nul && echo Outside IP: Accepted >> report.txt || echo Outside IP: Fail >> report.txt' >> triage.bat
'ping -4 -n 2 google.com | find "TTL=" >nul && echo Website Name: Accepted >> report.txt || echo Website Name: Fail >> report.txt' >> triage.bat
'nslookup google.com 2>nul | find "Name:" >nul && echo DNS Lookup: Accepted >> report.txt || echo DNS Lookup: Fail >> report.txt' >> triage.bat
'chkdsk C: > disk.txt' >> triage.bat
'find "found no problems" disk.txt >nul && echo Disk Check: Accepted >> report.txt || echo Disk Check: Fail >> report.txt' >> triage.bat
'sfc /verifyonly > sfc.txt' >> triage.bat
'powershell -c "Get-Content sfc.txt -Encoding Unicode" | Find "did not find any integrity violations" >nul && echo System Files: Accepted >> report.txt || echo System Files: Fail >> report.txt' >> triage.bat

'hostname >> report.txt' >> triage.bat
'whoami /all >> report.txt' >> triage.bat
'systeminfo >> report.txt' >> triage.bat
'net user >> report.txt' >> triage.bat
'ipconfig /all >> report.txt' >> triage.bat
'tracert -d -h 15 -w 1000 8.8.8.8 >> report.txt' >> triage.bat
'netstat -ano >> report.txt' >> triage.bat
'gpresult /r >> report.txt' >> triage.bat
'findstr /v "Progress:" disk.txt >> report.txt' >> triage.bat

'del disk.txt sfc.txt' >> triage.bat
'echo Done. Open report.txt in the %COMPUTERNAME% Folder.' >> triage.bat
'pause' >> triage.bat
(Get-Content triage.bat) | Set-Content triage.bat -Encoding ascii
