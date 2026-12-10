# Dateien für Linux auf der PS4

Hier sind die drei Dateien, die du für die Anleitung brauchst. Jede hat einen **direkten Download-Link**. Du musst kein anderes Repository öffnen und dich nirgends anmelden.

> **Warum liegen die Dateien nicht im Repository?**
> GitHub erlaubt in einem Repository keine Dateien über 100 MB. Die Distribution ist 1,84 GB groß. Darum steht hier für jede Datei ein direkter Link. Ein Klick lädt die Datei herunter.

**Schneller Weg:** Starte `dateien-holen.sh` (Linux, macOS) oder `dateien-holen.ps1` (Windows). Das Skript lädt alles, prüft die Prüfsumme und benennt die Dateien richtig.

---

## 1. Kernel (`bzImage`)

Nimm **genau einen** Kernel, passend zu deinem Modell. Ein falscher Kernel führt zu einem schwarzen Bildschirm.

| Modell (Southbridge) | PS4-Version | Link | Größe | SHA-256 |
| --- | --- | --- | --- | --- |
| **Aeolia** | CUH-10xx, 11xx, 12xx | [bzImageAeolia herunterladen](https://github.com/ps4boot/ps4-linux/releases/download/v1/bzImageAeolia) | 6,86 MB | `d0fd362897bc382ba58878e3909aa53d74011c3b8418b508a7bf2559ae6161dc` |
| **Belize** | PS4 Pro CUH-70xx, 71xx, 72xx | [bzImage herunterladen](https://github.com/ps4boot/ps4-linux/releases/download/v1/bzImage) | 6,85 MB | `4639773c403c9cf0b47ac477443a5973166c7ae6f130f9a2754ad1eea3458f7e` |
| **Baikal** | Slim und Pro CUH-20xx, 21xx, 22xx | [bzImageBaikal herunterladen](https://github.com/ps4boot/ps4-linux/releases/download/v1/bzImageBaikal) | 6,90 MB | `127cfb73f6101d150ea6733cdbdf2d0befd38911ba6df8aa46828fba3f89a043` |

Das sind Kernel 5.3.18 von Mircoho. Sie passen zu dem Initramfs unten.

**Wichtig:** Benenne die Datei nach dem Download in **`bzImage`** um (ohne `Aeolia`, `Belize` oder `Baikal` im Namen).

Dein Modell findest du unter **Einstellungen → System → Systeminformationen** in der Zeile `Southbridge`.

---

## 2. Initramfs (`initramfs.cpio.gz`)

| Datei | Link | Größe | SHA-256 |
| --- | --- | --- | --- |
| `initramfs.cpio.gz` | [initramfs.cpio.gz herunterladen](https://github.com/hippie68/psxitarch-how-to/releases/download/v1.00/initramfs.cpio.gz) | 4,08 MB | `2884ec253b47ade44b8bacf23a96ed73207c67562d44a58ebe6c8cf05a17ce7d` |

Das ist das Initramfs von Hippie68. Es richtet die Partitionen richtig aus und enthält `install-linux-ext.sh` und `resume-boot`.

**Wichtig:** Der Name muss genau `initramfs.cpio.gz` bleiben.

---

## 3. Distribution (`psxitarch.tar.xz`)

| Datei | Link | Größe | Hinweis |
| --- | --- | --- | --- |
| `psxitarch.tar.xz` | [psxitarch.tar.xz herunterladen](https://github.com/hippie68/psxitarch-how-to/releases/download/2021-08-19/psxitarch.tar.xz) | 1,84 GB | fertiges Arch Linux mit Mesa und Emulatoren |

Das ist die aktualisierte Version von Hippie68 (Original: PS3ITA). Der Download dauert je nach Leitung 10 bis 40 Minuten.

**Login:** Benutzer `psxita`, Passwort `changeit`.

**Wichtig:** Der Name muss genau `psxitarch.tar.xz` bleiben.

---

## 4. Alles prüfen

Öffne ein Terminal in dem Ordner mit den Dateien.

**Linux und macOS:**

```bash
sha256sum bzImage initramfs.cpio.gz
```

**Windows (PowerShell):**

```powershell
Get-FileHash bzImage, initramfs.cpio.gz -Algorithm SHA256
```

Vergleiche die Werte mit der Tabelle oben. Wenn ein Wert nicht passt, lade die Datei neu. Eine kaputte Datei führt zu einem schwarzen Bildschirm oder zu einem Abbruch bei der Installation.

---

## 5. Welche Datei wohin?

| Datei | Ziel |
| --- | --- |
| `bzImage` | kleine FAT32-Partition (50 MB) auf dem Stick |
| `initramfs.cpio.gz` | kleine FAT32-Partition (50 MB) auf dem Stick |
| `psxitarch.tar.xz` | entpacken auf die EXT4-Partition mit dem Label `psxitarch` |

Die genauen Schritte stehen in [README.md](README.md) ab Abschnitt 3.

---

## Quellen

- Kernel: [ps4boot/ps4-linux](https://github.com/ps4boot/ps4-linux/releases) (Mircoho, 5.3.18)
- Initramfs und Distribution: [hippie68/psxitarch-how-to](https://github.com/hippie68/psxitarch-how-to/releases)
- Original-Distribution: [psxita.it](https://www.psxita.it/psxitarch-v3/) (PS3ITA)
- Weitere Kernel: [ps4linux.com/downloads](https://ps4linux.com/downloads/)

Alle Dateien sind fremde Werke. Die Rechte liegen bei den genannten Autoren. Nutzung auf eigene Gefahr. Keine Garantie und kein Support.
