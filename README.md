# Linux auf der PS4 vom USB-Stick

Diese Anleitung zeigt, wie du auf einer **gejailbreakten PlayStation 4** ein Linux-System von einem **USB-Stick** installierst und startest. Das komplette System liegt auf dem Stick. Die interne PS4-Festplatte bleibt unberührt.

- **[JAILBREAK.md](JAILBREAK.md)** — so jailbreakst du deine PS4 (Firmware, Browser-Methode, GoldHEN)
- **[SPIELE.md](SPIELE.md)** — welche PC-Spiele laufen, welche nicht, und was mit deinen PS4-Spielen passiert
- **[EMULATOREN.md](EMULATOREN.md)** — RetroArch und andere Emulatoren: welche Konsolen laufen
- **README.md** (diese Seite) — Linux vom USB-Stick installieren und starten

> **Hinweis:** Dieses Repository erklärt keinen Jailbreak im Detail. Es ist eine Dokumentation für Bastler und Forscher. Nutzung auf eigene Gefahr.

---

## 1. Voraussetzungen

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
3. **Distribution** — ein `tar.xz`-Archiv, zum Beispiel Arch, Artix, Debian, Ubuntu oder Kali

Gute Quellen:

- Kernel und Loader: [ps4-linux/ps4-linux-loader](https://github.com/ps4-linux/ps4-linux-loader/releases)
- Aktueller Kernel 7.0: [rmuxnet/ps4-linux-12xx](https://github.com/rmuxnet/ps4-linux-12xx)
- Fertige Arch-Images: [LupusEtFlos/ArtixLinux-on-PS4](https://github.com/LupusEtFlos/ArtixLinux-on-PS4)
- Linux-Payloads im Browser: [webkitty.arabpixel.net](http://webkitty.arabpixel.net/)

Benenne die Dateien genau so: `bzImage`, `initramfs.cpio.gz`, `psxitarch.tar.xz`.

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
mkdir /newroot/sys /newroot/tmp /newroot/var/cache /newroot/var/log /newroot/var/tmp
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

## Quellen

- [PS4 Linux Tutorial von DionKill](https://dionkill.github.io/ps4-linux-tutorial/)
- [ps4-linux/ps4-linux-loader](https://github.com/ps4-linux/ps4-linux-loader)
- [rmuxnet/ps4-linux-12xx](https://github.com/rmuxnet/ps4-linux-12xx)
- [ps4linux.com](https://ps4linux.com/)
- [blue0x1/PS4-Multiboot](https://github.com/blue0x1/PS4-Multiboot)
- [ConsoleMods Wiki — PS4 Jailbreak](https://consolemods.org/wiki/PS4:Standard_Jailbreak)

## Lizenz

MIT. Nutzung auf eigene Gefahr. Keine Garantie und kein Support.
