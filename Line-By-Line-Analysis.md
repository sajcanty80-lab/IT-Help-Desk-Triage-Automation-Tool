# Contents

- [Setup (lines 1-5)](#setup-lines-1-5)
- [Report header (lines 7-9)](#report-header-lines-7-9)
- [Tests (lines 11-20)](#tests-lines-11-20)
- [Details (lines 22-30)](#details-lines-22-30)
- [Cleanup and finish (lines 32-34)](#cleanup-and-finish-lines-32-34)

---

# Setup (lines 1-5)

Line 1
---

' = turns the string into plain text in PowerShell to be printed on the screen

> = creates the file and sends the text into the file that follows

>> = pastes the text in the file that follows on the next empty line

Echo Off = a command that stops showing every command on the screen before it runs.

@ = hides the following line from actually being printed into the file

' ' = anything within the single quotes is actually cmd prompt language, not PowerShell, because Batch files run in cmd prompt.

Line 2
---

cd = change directory 

/d = allows reports to end up back on a USB if a USB is used

%~dp0 = is the folder where triage.bat itself is saved 

" " = putting quotation marks around folder names is a safe habit I am adopting to allow for spaces in folder names.

/d %~dp0 = together, this saves the report.txt wherever triage.bat is stored

Line 3
---

mkdir = Make directory 

%COMPUTERNAME% = is replaced by Windows with the computer's name 

2>nul = gets rid of any error messages 

2 = the error-message channel

1 = the normal output channel

> = sends output somewhere

nul = remove or trash
Together, 2>nul means error messages are sent to the trash (removed).

This means that if you run this file twice and this folder already exists, it won't print an error or a subdirectory, because nothing is actually wrong.g

Line 4
---

Now we are navigating to the correct folder to run the batch file, so everything you do is contained in that folder.

Line 5
---

echo = is just showing the text by itself in the file

Running Triage Automation, please wait' >> triage.bat = this is just showing a message within the Batch file, not the actual report, showing it is running and asking you  to be patient 

Line 6
---

Skipped

---

# Report header (lines 7- 9)

Line 7
---

%date% and %time% = are cmd prompts to show the date and time; these will be echoed into each report as a timestamp; this allows for baseline reports, and then any configuration changes afterward can be easily noticed compared to the baseline 

> = this is the actual creation of the report.txt 

report.txt = is the actual file that is made from the Batch file created inside the PC's folder

Line 8
---

This entire line writes the name of the PC on the next available line of report.txt

Line 9
---

%USERDOMAIN% = in the cmd prompt shows where the account belongs 

%USERNAME% = in the cmd prompt shows the account running the script; if you're running the full health check and everything, you will be forced to run it as admin, because it's unnecessary to check.

This line shows the user domain and the username of the person running the batch file.

Line 10
---

Skipped

---

# Tests (lines 11-20)

Line 11
---

This is just a reminder in report.txt that the user must run this file as full admin to get the entire health and system scan; however, a regular double-click will run the file normally regardless of the user. 

Line 12
---

This is the first Accepted/Fail test.

ping  = sends a small message and waits for the answer as a test to see if the device being pinged is reachable or active 

-n 2 = sends only 2 messages; the normal is 4, but 2 gets the same outcome faster

127.0.0.1 = the loopback address for the PC

| = Whatever the results were from the ping command are then handed over to the next command instead of the actual report

find "TTL=" = look for TTL in the ping results 

>nul = this command finds the "TTL=" and prints the outcome; however, we do not actually care about the TTL, only if it was  found, so we use >nul to throw out the line, but take the outcome and continue through the code 

&& = if the ping was found, do the next part

echo Own Network Stack: Accepted >> report.txt = Writes pass in the report.txt 

|| = if the ping was lost or timed out, then do the following 

echo Own Network Stack: Fail >> report.txt = writes fail in the report.txt

Line 13
---

192.168.1.1 = the IP address of the default gateway the router); default gateway (successful ping to the router and you can reach access. 

Uses the same pass/fail test language as in Line 12

Line 14
---

8.8.8.8 = Google's public DNS server to ping; shows access to the internet

Uses the same pass/fail test language as in Line 12

Line 15
---

-4 = this specifies only IPv4 addresses; it does not include TTL, and my code is reliant on the outcome including "TTL=". Considering IPv6 would not include TTL, it would be a false Fail, so Ispecified IPv44 only

google.com = the website name that is meant to be resolved into its correct IP, showing correct DNS resolution, and is meant to be pinged, proving that if the Outside IP fails to reach and so does this command, then it shows there is a problem with the internet, and if only the Outside IP works, it means that the internet is accessible, but DNS resolution failed

Line 16
---

nslookup = proves that the DNS server is correctly configured and working

Line 17
---

chkdsk = this is a command to scan the drive's file system for errors 

C: = this is meant to tell the chkdsk command the specific drive to check, and C: is the one that Windows lives on

> = only one because we are creating a new file specifically for the chkdsk outcome

disk.txt = is the new file being introduced meant to hold the chkdsk outcome

Line 18
---

This uses the pass/fail language, but instead for the chkdsk outcome.e 

find "found no problem" disk.txt = looks for this exact text, in this exact file, and if it does not exist, it fails

If a problem is found, back up the files, then run chkdsk C: /f; this repairs the files at the next restart.t

Line 19
---

sfc = this is a system file checker; it looks at the Windows files on the current computer and compares them to known good copies Windows keeps, usually found in C:\Windows\System32

/verifyonly = ensures that it only checks and never actually repairs itself

/scannow = is not used; however, it is /verifyonly's counterpart; it scans and repairs automatically; the reason it does not is that this file is meant to look and allow the help desk professionals to do their job 

> = sending the output into a new, fresh file specifically for the outcome of sfc

sfc.txt = is the new file being introduced to hold the sfc outcome

Line 20
---

powershell = so this code is being made in PowerShell, but batch files run in Command Prompt, so it is being run in cmd prompt; the powershell command starts PowerShell to do a job 

-c = this follows the PowerShell command by simply opening PowerShell, and whatever follows -c is meant to be run inside the double quotes, then close PowerShell

Get-Content sfc.txt = asks PowerShell to read the sfc.txt file.

-Encoding Unicode = it then asks PowerShell to read sfc.txt as Unicode, because sfc writes in Unicode 

Then it's just the pass/fail language: once the specific line is found, then throw the found line out, and if accepted then && and if failed ||

The reason it is run on PowerShell is because of the structure of Unicode; Unicode is run with spaces between the letters, and if read regularly on cmd prompt, the scan would have failed because of the spaces, so calling PowerShell to turn it back into normal text and find the string we need for a pass or fail is easier.

Line 21 
---

Skipped 

---

# Details (lines 22-30)

Line 22
---

hostname = prints the computer's name to the file 

Line 23
---

whoami = prints the account running the script to the file

/all = shows everything about it, not just the name, but also privileges, SID, and Group information

Line 24
---

Systeminfo = prints the computer system's information, such as the Windows version and build

Line 25
---

net user = lists the local user accounts, the ones that specifically live on this PC

Line 26
---

ipconfig = shows the IP configuration and the network settings

/all = shows every detail of the configuration of the internet and IP, and even the DHCP

Line 27
---

tracert = this is a simple traceroute command that lists every hop the traffic goes through to reach its destination 

-d = show only the IP addresses, not the actual names of each hop; this way it's much faster

-h 15 = stop after 15 hops; 30 hops is usually normal, but 8.8.8.8 should be reached sooner

-w 1000 = at most for each destination that is stopped at, wait at most 1 second

Line 28
---

netstat = shows all the pc's connections 

-a = shows all active and open ports

-n = shows only the numbers and never the actual name lookups so that it is much faster

-o = shows the PID; shows the owner

Line 29
---

gpresult = shows the policies that are in effect for the user 

/r = shows a shorter summary version; the original shows an entire HTML report

Line 30
---

findstr = this is a find string command and searches a specific text, in this scenario, disk.txt, for a specific string

/v = this flips the purpose of findstr to find the lines that don't contain the text mentioned, in this case "Progress:"

So it finds the lines that don't say "Progress:", copies them, and pastes them into report.txt; this helps get rid of all the fluff in the disk.txt file that constantly says " Progress: 12000 of 4500000 the entire time.

Line 31
---

Skipped

---

# Cleanup and finish (lines 32-34)

Line 32
---

del = delete files

This deletes disk.txt and sfc.txt because they were only temporary files that were parsed, and their core outcome was removed and transferred to report.txt

Line 33
---

This is the final message that tells the user that the file is done and where to check report.txt in the %COMPUTERNAME% folder.r

Line 34
---

pause = stops and shows "Press any key to continue..." 

This prevents the file from closing immediately and allows the user to read the final message before clicking out.

Line 35
---

Get-Content triage.bat = reads every line of the file, which is in UTF-16 format.

() = reads the whole file into memory first 

Set-Content triage.bat = writes the lines back to the same file, replacing the legacy version.n 

-Encoding ascii = saves it as plain text, the format used for Command Prompt

Overall, this allows Windows PowerShell 5.1 to save files as UTF-16 because of > and >>, which makes them unreadable in Command Prompt, so it converts them to plain text for Command Prompt.

Reminder: this applies only to legacy PowerShell models; in PowerShell 7, for example, the file is already written correctly, so it just rewrites it—redundant, but it allows other legacy PowerShell models to run it as well. 
