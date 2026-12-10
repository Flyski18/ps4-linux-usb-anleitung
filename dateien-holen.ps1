# Laedt die drei Dateien fuer Linux auf der PS4 herunter (Windows).
# Nutzung: .\dateien-holen.ps1 -Modell aeolia|belize|baikal [-Ziel ps4-linux-dateien]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("aeolia", "belize", "baikal")]
    [string]$Modell,

    [string]$Ziel = "ps4-linux-dateien"
)

$ErrorActionPreference = "Stop"

switch ($Modell) {
    "aeolia" {
        $KernelUrl = "https://github.com/ps4boot/ps4-linux/releases/download/v1/bzImageAeolia"
        $KernelSha = "d0fd362897bc382ba58878e3909aa53d74011c3b8418b508a7bf2559ae6161dc"
    }
    "belize" {
        $KernelUrl = "https://github.com/ps4boot/ps4-linux/releases/download/v1/bzImage"
        $KernelSha = "4639773c403c9cf0b47ac477443a5973166c7ae6f130f9a2754ad1eea3458f7e"
    }
    "baikal" {
        $KernelUrl = "https://github.com/ps4boot/ps4-linux/releases/download/v1/bzImageBaikal"
        $KernelSha = "127cfb73f6101d150ea6733cdbdf2d0befd38911ba6df8aa46828fba3f89a043"
    }
}

$InitramfsUrl = "https://github.com/hippie68/psxitarch-how-to/releases/download/v1.00/initramfs.cpio.gz"
$InitramfsSha = "2884ec253b47ade44b8bacf23a96ed73207c67562d44a58ebe6c8cf05a17ce7d"
$DistroUrl = "https://github.com/hippie68/psxitarch-how-to/releases/download/2021-08-19/psxitarch.tar.xz"

New-Item -ItemType Directory -Force -Path $Ziel | Out-Null

function Get-Datei {
    param([string]$Url, [string]$Datei)
    Write-Host "  lade $Datei ..."
    Invoke-WebRequest -Uri $Url -OutFile $Datei -UseBasicParsing
}

function Test-Datei {
    param([string]$Datei, [string]$Erwartet)
    $ist = (Get-FileHash -Path $Datei -Algorithm SHA256).Hash.ToLower()
    if ($ist -ne $Erwartet) {
        Write-Host "FEHLER: $Datei ist beschaedigt. Lade die Datei neu." -ForegroundColor Red
        Write-Host "  erwartet: $Erwartet"
        Write-Host "  bekommen: $ist"
        exit 1
    }
    Write-Host "  OK: $Datei" -ForegroundColor Green
}

Write-Host "1/3  Kernel ($Modell) ..."
Get-Datei $KernelUrl (Join-Path $Ziel "bzImage")
Test-Datei (Join-Path $Ziel "bzImage") $KernelSha

Write-Host "2/3  Initramfs ..."
Get-Datei $InitramfsUrl (Join-Path $Ziel "initramfs.cpio.gz")
Test-Datei (Join-Path $Ziel "initramfs.cpio.gz") $InitramfsSha

Write-Host "3/3  Distribution (1,84 GB, das dauert) ..."
Get-Datei $DistroUrl (Join-Path $Ziel "psxitarch.tar.xz")

Write-Host ""
Write-Host "Fertig. Die Dateien liegen in: $Ziel" -ForegroundColor Green
Get-ChildItem $Ziel | Format-Table Name, Length
Write-Host "Jetzt weiter mit README.md, Abschnitt 3 (USB-Stick vorbereiten)."
