# TSK FORENSICS ASCII PRESENTATION

## PowerShell Terminal Presentation Version

```powershell
# ============================================================
#  TSK DIGITAL FORENSICS PRESENTATION BY BRYAN TREANTON
#  IT 322 - Sleuth Kit Investigation
#  Presenter: Bryan Treanton
# ============================================================

Clear-Host

function Pause-Screen {
    Write-Host ""
    Read-Host "Press ENTER to continue"
}

function Header {
    param([string]$Title)

    Clear-Host
    Write-Host "============================================================" -ForegroundColor Cyan
    Write-Host "  TSK DIGITAL FORENSICS PRESENTATION BY BRYAN TREANTON" -ForegroundColor Green
    Write-Host "============================================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host " $Title" -ForegroundColor Yellow
    Write-Host ""
}

function Main-Menu {
    Header "MAIN MENU"

    Write-Host "[1] Lab Objective"
    Write-Host "[2] Environment Setup"
    Write-Host "[3] Evidence Verification"
    Write-Host "[4] Partition Analysis (mmls)"
    Write-Host "[5] Filesystem Analysis (fsstat)"
    Write-Host "[6] File Enumeration (fls)"
    Write-Host "[7] Recursive Enumeration"
    Write-Host "[8] Orphan File Analysis"
    Write-Host "[9] Recovery Attempt (icat)"
    Write-Host "[10] Findings & Conclusion"
    Write-Host "[0] Exit"
    Write-Host ""

    $choice = Read-Host "Select an option"

    switch ($choice) {
        "1" { Objective }
        "2" { Environment }
        "3" { Evidence }
        "4" { MMLS }
        "5" { FSSTAT }
        "6" { FLS }
        "7" { Recursive }
        "8" { ISTAT }
        "9" { ICAT }
        "10" { Conclusion }
        "0" { exit }
        default {
            Write-Host "Invalid selection." -ForegroundColor Red
            Start-Sleep 1
            Main-Menu
        }
    }
}

function Objective {
    Header "LAB OBJECTIVE"

    Write-Host "Use Sleuth Kit forensic tools to:" -ForegroundColor White
    Write-Host ""
    Write-Host " - Analyze a forensic disk image"
    Write-Host " - Identify partition structures"
    Write-Host " - Examine filesystem metadata"
    Write-Host " - Enumerate files and directories"
    Write-Host " - Investigate orphaned filesystem artifacts"
    Write-Host " - Attempt forensic recovery of deleted data"
    Write-Host ""
    Write-Host "Toolset Used:" -ForegroundColor Green
    Write-Host " - mmls"
    Write-Host " - fsstat"
    Write-Host " - fls"
    Write-Host " - istat"
    Write-Host " - icat"

    Pause-Screen
    Main-Menu
}

function Environment {
    Header "ENVIRONMENT SETUP"

    Write-Host "WORKING DIRECTORIES" -ForegroundColor Cyan
    Write-Host ""
    Write-Host " E:\Tools"
    Write-Host " E:\Evidence"
    Write-Host " E:\Cases"
    Write-Host ""

    Write-Host "DOWNLOAD COMMAND" -ForegroundColor Cyan
    Write-Host ""
    Write-Host ' Invoke-WebRequest -Uri "https://github.com/sleuthkit/sleuthkit/releases/download/sleuthkit-4.12.1/sleuthkit-4.12.1-win32.zip" -OutFile "E:\Tools\sleuthkit.zip"'
    Write-Host ""

    Write-Host "EXTRACTION COMMAND" -ForegroundColor Cyan
    Write-Host ""
    Write-Host ' Expand-Archive -Path "E:\Tools\sleuthkit.zip" -DestinationPath "E:\Tools\sleuthkit"'

    Pause-Screen
    Main-Menu
}

function Evidence {
    Header "EVIDENCE VERIFICATION"

    Write-Host "FORENSIC IMAGE SELECTED" -ForegroundColor Green
    Write-Host ""
    Write-Host ' C:\Users\Administrator\Desktop\Metasploitable.vmdk'
    Write-Host ""

    Write-Host "EVIDENCE VERIFICATION COMMANDS" -ForegroundColor Cyan
    Write-Host ""
    Write-Host ' Test-Path "C:\Users\Administrator\Desktop\Metasploitable.vmdk"'
    Write-Host ' Get-Item "C:\Users\Administrator\Desktop\Metasploitable.vmdk"'
    Write-Host ""

    Write-Host "RESULTS" -ForegroundColor Yellow
    Write-Host ""
    Write-Host " - File accessible"
    Write-Host " - Approximate size: 1.9 GB"
    Write-Host " - Valid VMDK forensic image"

    Pause-Screen
    Main-Menu
}

function MMLS {
    Header "PARTITION ANALYSIS - MMLS"

    Write-Host "COMMAND USED" -ForegroundColor Cyan
    Write-Host ""
    Write-Host ' .\mmls.exe "C:\Users\Administrator\Desktop\Metasploitable.vmdk"'
    Write-Host ""

    Write-Host "KEY FINDINGS" -ForegroundColor Green
    Write-Host ""
    Write-Host " Linux Partition (0x83)"
    Write-Host " Start Sector: 63"
    Write-Host ""
    Write-Host " Linux LVM Partition (0x8e)"
    Write-Host " Start Sector: 482013"
    Write-Host ""

    Write-Host "FORENSIC IMPORTANCE" -ForegroundColor Yellow
    Write-Host ""
    Write-Host " Partition offsets are required for deeper filesystem analysis"
    Write-Host " using Sleuth Kit forensic tools."

    Pause-Screen
    Main-Menu
}

function FSSTAT {
    Header "FILESYSTEM ANALYSIS - FSSTAT"

    Write-Host "COMMAND USED" -ForegroundColor Cyan
    Write-Host ""
    Write-Host ' .\fsstat.exe -o 63 "C:\Users\Administrator\Desktop\Metasploitable.vmdk"'
    Write-Host ""

    Write-Host "FILESYSTEM FINDINGS" -ForegroundColor Green
    Write-Host ""
    Write-Host " File System Type : Ext3"
    Write-Host " Source OS       : Linux"
    Write-Host " Root Inode      : 2"
    Write-Host " Block Size      : 1024"
    Write-Host " Inode Range     : 1 - 60241"
    Write-Host ""

    Write-Host "FORENSIC VALUE" -ForegroundColor Yellow
    Write-Host ""
    Write-Host " fsstat provides low-level filesystem metadata including"
    Write-Host " inode structures, timestamps, and filesystem layout."

    Pause-Screen
    Main-Menu
}

function FLS {
    Header "FILE ENUMERATION - FLS"

    Write-Host "COMMAND USED" -ForegroundColor Cyan
    Write-Host ""
    Write-Host ' .\fls.exe -o 63 "C:\Users\Administrator\Desktop\Metasploitable.vmdk"'
    Write-Host ""

    Write-Host "TOP LEVEL FILESYSTEM CONTENTS" -ForegroundColor Green
    Write-Host ""
    Write-Host " lost+found"
    Write-Host " boot"
    Write-Host " grub"
    Write-Host " initrd.img"
    Write-Host " vmlinuz"
    Write-Host ""

    Write-Host "FORENSIC VALUE" -ForegroundColor Yellow
    Write-Host ""
    Write-Host " fls allows investigators to enumerate files and directories"
    Write-Host " directly from forensic images without mounting them."

    Pause-Screen
    Main-Menu
}

function Recursive {
    Header "RECURSIVE ENUMERATION"

    Write-Host "COMMAND USED" -ForegroundColor Cyan
    Write-Host ""
    Write-Host ' .\fls.exe -r -o 63 "C:\Users\Administrator\Desktop\Metasploitable.vmdk"'
    Write-Host ""

    Write-Host "DISCOVERED FILES" -ForegroundColor Green
    Write-Host ""
    Write-Host " menu.lst"
    Write-Host " stage1"
    Write-Host " stage2"
    Write-Host " device.map"
    Write-Host ""

    Write-Host "ORPHANED FILES IDENTIFIED" -ForegroundColor Red
    Write-Host ""
    Write-Host " OrphanFile-50211"
    Write-Host " OrphanFile-50217"
    Write-Host " OrphanFile-50218"
    Write-Host ""

    Write-Host "FORENSIC VALUE" -ForegroundColor Yellow
    Write-Host ""
    Write-Host " Recursive enumeration exposes deeper filesystem structures"
    Write-Host " and potentially deleted or orphaned artifacts."

    Pause-Screen
    Main-Menu
}

function ISTAT {
    Header "ORPHAN FILE METADATA ANALYSIS"

    Write-Host "COMMAND USED" -ForegroundColor Cyan
    Write-Host ""
    Write-Host ' .\istat.exe -o 63 "C:\Users\Administrator\Desktop\Metasploitable.vmdk" 50211'
    Write-Host ""

    Write-Host "INODE FINDINGS" -ForegroundColor Green
    Write-Host ""
    Write-Host " inode: 50211"
    Write-Host " Allocation Status : Not Allocated"
    Write-Host " Owner UID/GID     : 0 / 0"
    Write-Host " File Size         : 0 bytes"
    Write-Host ""

    Write-Host "TIMESTAMPS" -ForegroundColor Cyan
    Write-Host ""
    Write-Host " Accessed : 2010-04-28 13:54:28"
    Write-Host " Modified : 2010-04-28 13:58:28"
    Write-Host " Deleted  : 2010-04-28 13:58:28"
    Write-Host ""

    Write-Host "FORENSIC VALUE" -ForegroundColor Yellow
    Write-Host ""
    Write-Host " Metadata may remain recoverable even after file deletion."

    Pause-Screen
    Main-Menu
}

function ICAT {
    Header "RECOVERY ATTEMPT - ICAT"

    Write-Host "COMMAND USED" -ForegroundColor Cyan
    Write-Host ""
    Write-Host ' .\icat.exe -o 63 "C:\Users\Administrator\Desktop\Metasploitable.vmdk" 50211'
    Write-Host ""

    Write-Host "RESULT" -ForegroundColor Green
    Write-Host ""
    Write-Host " No recoverable content returned."
    Write-Host ""

    Write-Host "ANALYSIS" -ForegroundColor Yellow
    Write-Host ""
    Write-Host " Previous istat analysis identified inode 50211 as:"
    Write-Host ""
    Write-Host " - Not Allocated"
    Write-Host " - 0 byte file size"
    Write-Host ""
    Write-Host " This explains why no file content could be recovered."

    Pause-Screen
    Main-Menu
}

function Conclusion {
    Header "FINDINGS & CONCLUSION"

    Write-Host "FORENSIC TASKS COMPLETED" -ForegroundColor Green
    Write-Host ""
    Write-Host " [X] Partition Analysis"
    Write-Host " [X] Filesystem Identification"
    Write-Host " [X] File Enumeration"
    Write-Host " [X] Recursive Traversal"
    Write-Host " [X] Orphan File Detection"
    Write-Host " [X] Metadata Analysis"
    Write-Host " [X] Recovery Attempt"
    Write-Host ""

    Write-Host "FINAL ASSESSMENT" -ForegroundColor Cyan
    Write-Host ""
    Write-Host " Sleuth Kit successfully identified and analyzed an Ext3"
    Write-Host " Linux filesystem contained within a Metasploitable VMDK"
    Write-Host " forensic disk image."
    Write-Host ""

    Write-Host " The investigation demonstrated real-world forensic"
    Write-Host " methodologies including partition analysis, filesystem"
    Write-Host " traversal, orphaned artifact discovery, and inode analysis."
    Write-Host ""

    Write-Host " Investigator: Bryan Treanton" -ForegroundColor Yellow

    Pause-Screen
    Main-Menu
}

Main-Menu
```

## How To Run

Save the script as:

```text
TSK_Forensics_Presentation.ps1
```

Then run from PowerShell:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\TSK_Forensics_Presentation.ps1
```

This launches an interactive ASCII forensic presentation directly inside PowerShell.
