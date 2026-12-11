# Linux auf der PS4 vom USB-Stick

Diese Anleitung zeigt, wie du auf einer **gejailbreakten PlayStation 4** ein Linux-System von einem **USB-Stick** installierst und startest. Das komplette System liegt auf dem Stick. Die interne PS4-Festplatte bleibt unberührt.

- **[DATEIEN.md](DATEIEN.md)** — alle Dateien mit direktem Download-Link und Prüfsumme
- **[JAILBREAK.md](JAILBREAK.md)** — so jailbreakst du deine PS4 (Firmware, Browser-Methode, GoldHEN)
- **[SPIELE.md](SPIELE.md)** — welche PC-Spiele laufen, welche nicht, und was mit deinen PS4-Spielen passiert
- **[EMULATOREN.md](EMULATOREN.md)** — RetroArch und andere Emulatoren: welche Konsolen laufen
- **[STEAMOS.md](STEAMOS.md)** — Steam und SteamOS auf der PS4: drei Wege, Anleitung, Grenzen
- **[SWITCH.md](SWITCH.md)** — Steam auf der Nintendo Switch: warum SteamOS nicht geht, Streamen, Linux
- **[LINUX-SWITCH.md](LINUX-SWITCH.md)** — Linux auf der Switch zum Nachlesen: Kapitel und Text des Videos
- **[Videos (Release)](https://github.com/Flyski18/ps4-linux-usb-anleitung/releases/tag/videos-2026-12)** — beide Erklärvideos als MP4-Datei: Linux auf der PS4 (12:55) und Linux auf der Switch (10:27)
- **README.md** (diese Seite) — Jailbreak in Kurzform, dann Linux vom USB-Stick

> **Hinweis:** Dieses Repository erklärt keinen Jailbreak im Detail. Es ist eine Dokumentation für Bastler und Forscher. Nutzung auf eigene Gefahr.

---

## 0. Jailbreak in 11 Schritten

Du brauchst keine Linux-Kenntnisse dafür. Die Menünamen können je nach Firmware und Sprache leicht anders heißen.

| Schritt | Was du machst | Was du siehst |
| --- | --- | --- |
| 1 | **Einstellungen → System → Systeminformationen** | Eine Zeile wie `Systemsoftware 11.00`. Das ist deine Firmware. |
| 2 | **Einstellungen → System → Automatische Downloads** | Schalter für Systemsoftware und Spiele. **Alle ausschalten.** |
| 3 | **Einstellungen → Netzwerk → Internetverbindung einrichten** | Auswahl `Einfach` oder `Benutzerdefiniert`. Wähle **Benutzerdefiniert**. |
| 4 | WLAN oder LAN, dann `IP-Adresse: Automatisch` und `DHCP-Hostname: Nicht angeben` | Die nächste Seite fragt nach dem DNS. |
| 5 | `DNS: Manuell` → `Primärer DNS: 62.210.38.117` → sekundär leer | MTU und Proxy auf `Automatisch` lassen. |
| 6 | `Internetverbindung testen` | `Verbunden` erscheint. Bei gesperrter DNS schlägt der Test fehl. |
| 7 | **Einstellungen → Benutzerhandbuch** | Statt der Anleitung öffnet sich eine Webseite mit einer Liste von Firmware-Versionen. |
| 8 | Wähle **deine Firmware** | Eine Seite mit Knöpfen wie `GoldHEN`, `Linux` oder `Payloads`. |
| 9 | Drücke **GoldHEN** | Der Bildschirm wird kurz schwarz oder bleibt hängen. Das ist normal. |
| 10 | Warte 10 bis 60 Sekunden | Meldung `GoldHEN loaded`. Manchmal passiert nichts sichtbar. |
| 11 | **Einstellungen** öffnen | Ganz unten steht **Debug-Einstellungen**. Das ist der Beweis. |

**Klappt die DNS nicht?** Dann blockiert dein Anbieter sie. Öffne den Browser und gehe direkt zu [webkitty.arabpixel.net](http://webkitty.arabpixel.net/) oder [karo218.ir](https://karo218.ir/). Wähle dort deine Firmware.

**Welche Firmware geht?** 4.50 bis 14.02. Darüber gibt es keine öffentliche Methode. Details: [JAILBREAK.md](JAILBREAK.md).

**Der Jailbreak bleibt nicht.** Im Ruhemodus bleibt er aktiv. Nach dem Ausschalten musst du ihn neu starten. Das dauert eine Minute.

---

## 1. Voraussetzungen für Linux

| Punkt | Details |
| --- | --- |
| Konsole | PS4 oder PS4 Pro, gejailbreakt (z. B. mit GoldHEN) |
| Firmware | 5.05 bis 13.52, 14.02 mit eigenem Payload |
| USB-Stick | mindestens 32 GB, besser 64 GB oder mehr, USB 3.0 |
| Zweiter Stick | optional, für den Installations-Modus mit Skript |
| PC | Windows, Linux oder macOS zum Vorbereiten des Sticks |
| Werkzeuge | GParted (Linux) oder ein Partitions-Tool unter Windows |

**Wichtig:** Der Stick wird komplett gelöscht. Sichere vorher alle Daten.

### Welches Modell habe ich?

| Southbridge | Modelle | Kernel |
| --- | --- | --- |
| Aeolia | erste PS4 (CUH-10xx, 11xx) | ja |
| Belize | PS4 Pro (CUH-70xx, 71xx, 72xx) | ja |
| Baikal | spätere Slim und Pro (CUH-20xx, 21xx, 22xx) | ja, teilweise noch experimentell |

Nutze immer den Kernel für dein Modell. Ein falscher Kernel führt zu einem schwarzen Bildschirm.

---

## 2. Dateien herunterladen

Du brauchst drei Dinge:

1. **Kernel** — `bzImage` (für dein Modell)
2. **Initramfs** — `initramfs.cpio.gz`
3. **Distribution** — `psxitarch.tar.xz`

Alle drei Dateien stehen mit **direktem Download-Link** in **[DATEIEN.md](DATEIEN.md)**. Du musst kein anderes Repository öffnen und dich nirgends anmelden.

### Alles in einem Schritt

Lade das Skript für dein System herunter und starte es mit deinem Modell:

**Linux oder macOS:**

```bash
bash dateien-holen.sh aeolia      # oder belize oder baikal
```

**Windows (PowerShell):**

```powershell
.\dateien-holen.ps1 -Modell aeolia
```

Das Skript lädt die drei Dateien, prüft die Prüfsumme und benennt sie richtig. Danach liegt im Ordner `ps4-linux-dateien`:

```
bzImage
initramfs.cpio.gz
psxitarch.tar.xz
```

### Von Hand

Öffne [DATEIEN.md](DATEIEN.md), klicke die Links an und prüfe danach die Prüfsumme. Benenne den Kernel in `bzImage` um (`bzImageAeolia` → `bzImage`).

> **Warum liegen die Dateien nicht im Repository?** GitHub erlaubt in einem Repository keine Dateien über 100 MB. Die Distribution ist 1,84 GB groß. Darum stehen die Dateien hinter direkten Links in [DATEIEN.md](DATEIEN.md).

---

## 3. USB-Stick vorbereiten (manuell, empfohlen)

Diese Methode ist etwas langsamer, funktioniert aber am zuverlässigsten.

1. Stecke den Stick an den PC.
2. Öffne GParted (oder ein Partitions-Tool unter Windows).
3. Erstelle eine neue Partitionstabelle: **msdos**.
4. Erste Partition: **50 MB, FAT32**, kein Label. Diese Partition bleibt am Anfang des Sticks.
5. Zweite Partition: **restlicher Platz, EXT4**, Label **`psxitarch`**.
6. Übernehme die Änderungen.
7. Kopiere `bzImage` und `initramfs.cpio.gz` auf die kleine FAT32-Partition.
8. Entpacke die Distribution auf die EXT4-Partition:

```bash
sudo tar -xvJpf psxitarch.tar.xz -C /run/media/DEINNAME/psxitarch --numeric-owner
```

Unter Windows kannst du das mit WSL machen. Das Label muss `psxitarch` heißen, sonst findet das Initramfs die Partition nicht.

---

## 4. Alternative: Installation mit Skript

1. Formatiere einen Stick komplett als **FAT32**.
2. Kopiere `bzImage`, `initramfs.cpio.gz` und `psxitarch.tar.xz` in das Hauptverzeichnis.
3. Stecke zusätzlich einen zweiten, leeren Stick an die PS4. Dieser wird das Linux-System.
4. Starte den Linux-Payload (Schritt 5).
5. Im Rescue Shell:

```bash
install-linux-ext.sh
```

Das Skript fragt nach dem Quell-Stick und nach dem Ziel-Stick. Danach dauert die Installation je nach Stick 10 bis 30 Minuten.

> **Achtung:** Entferne vorher eine Disk aus dem Laufwerk, sonst kann die Installation beschädigt werden:
> ```bash
eject /dev/sr0
```

---

## 5. Linux-Payload starten

1. Stecke den fertigen Stick an die PS4.
2. Öffne den Browser und gehe zu `http://webkitty.arabpixel.net`.
3. Wähle oben den Tab **Linux**.
4. Warte, bis der Cache fertig ist.
5. Lade einen Payload mit **1 GB VRAM oder weniger**. Beim ersten Start ist das Pflicht.
6. Nach der Installation kannst du 2 GB VRAM nehmen.

Ohne Internet: Lade den Payload aus den Releases von [ps4-linux-loader](https://github.com/ps4-linux/ps4-linux-loader/releases), kopiere ihn nach `/data/payloads/` und starte ihn über GoldHEN (`Utilities > PayLoader`) oder über die App **Payload Guest**.

---

## 6. Starten und Fehler beheben

Nach dem Payload startet Linux normalerweise direkt in den Desktop.

Wenn nur ein **Rescue Shell** erscheint:

```bash
resume-boot
```

Wenn das nicht hilft:

```bash
mount /dev/sdb2 /newroot
exec chroot
```

Fehler `mount: mounting /dev on /newroot/dev failed`: Die Ordner fehlen im Archiv. Lege sie an:

```bash
mkdir /newroot/dev /newroot/media /newroot/mnt /newroot/proc /newroot/run
```

> Führe `resume-boot` höchstens zweimal aus. Danach startet das System neu und stürzt ab. Nutze stattdessen `CTRL+ALT+DELETE`.

---

## 7. Häufige Probleme

| Problem | Ursache und Lösung |
| --- | --- |
| Schwarzer Bildschirm | Falscher Kernel für dein Modell. Nimm den Kernel für Aeolia, Belize oder Baikal. |
| Stick wird nicht gefunden | Label ist nicht `psxitarch`, oder die FAT32-Partition ist zu groß. |
| Installation bricht ab | Eine Disk lag im Laufwerk. Entferne sie und starte neu. |
| Nur Rescue Shell | `resume-boot` eingeben. |
| Kein Bild nach dem Start | VRAM im Payload zu hoch. Nimm 1 GB. |
| USB-Stick ist langsam | USB 3.0-Stick verwenden. USB 2.0 ist für ein System zu langsam. |

---

## 8. Nach der Installation

- Aktualisiere das System mit dem Paketmanager deiner Distribution.
- Für 3D-Grafik: installiere die passenden Mesa-Treiber.
- Übertrage Dateien per FTP (GoldHEN, Port 2121) oder per USB.
- Übertakte die GPU nicht. Die Kühlung der PS4 ist dafür nicht gebaut.
- Spiele: siehe [SPIELE.md](SPIELE.md) und [EMULATOREN.md](EMULATOREN.md).

---

## 9. Steam oder SteamOS statt psxitarch?

Du willst lieber Steam mit Konsolen-Oberfläche statt eines Desktop-Linux? Das geht auch.

- **Einfachster Weg:** Steam auf dein psxitarch installieren. Zwei Befehle, 10 Minuten:

```bash
sudo pacman -S steam
steam -bigpicture
```

- **Echtes SteamOS:** Es gibt Ports von SteamOS 3 für die PS4. Der älteste ist von 2022, der neueste von September 2026. Beide brauchen denselben Jailbreak und dieselbe USB-Methode wie diese Anleitung.

Die vollständige Anleitung mit allen drei Wegen, den Ports, den Logins, der Auslagerungsdatei und den bekannten Fehlern steht in **[STEAMOS.md](STEAMOS.md)**.

> Die offizielle SteamOS-Datei von Valve läuft **nicht** auf der PS4. Valve liefert keine Treiber für den Grafikchip der Konsole.

---

## 10. Und auf der Nintendo Switch?

Auf einer Switch läuft SteamOS **nicht**. Die Switch hat einen ARM-Prozessor, SteamOS ist für x86-PCs gebaut. Steam-Spiele auf der Switch gehen trotzdem — am besten über **Streamen vom PC** mit Moonlight. Wie das geht, steht in **[SWITCH.md](SWITCH.md)**.

Linux selbst läuft auf der Switch nur beim Modell **V1, unpatched**. Der Weg über Hekate, SD-Partitionen, L4T Ubuntu und das Megascript steht Schritt für Schritt in **[LINUX-SWITCH.md](LINUX-SWITCH.md)** — dort liegen auch die Kapitel und der komplette Text des Videos.

---

## Quellen

- [PS4 Linux Tutorial von DionKill](https://dionkill.github.io/ps4-linux-tutorial/)
- [ps4-linux/ps4-linux-loader](https://github.com/ps4-linux/ps4-linux-loader)
- [ps4boot/ps4-linux — Kernel 5.3.18](https://github.com/ps4boot/ps4-linux/releases)
- [hippie68/psxitarch-how-to](https://github.com/hippie68/psxitarch-how-to)
- [ps4linux.com](https://ps4linux.com/)
- [blue0x1/PS4-Multiboot](https://github.com/blue0x1/PS4-Multiboot)
- [ConsoleMods Wiki — PS4 Jailbreak](https://consolemods.org/wiki/PS4:Standard_Jailbreak)

## Lizenz

MIT. Nutzung auf eigene Gefahr. Keine Garantie und kein Support.
