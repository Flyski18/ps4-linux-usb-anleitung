# SteamOS auf der PS4

SteamOS ist das Linux-System von Valve. Es steckt im Steam Deck und startet direkt in den **Big-Picture-Modus** (die Konsolen-Oberfläche von Steam). Auf einer gejailbreakten PS4 läuft es — aber nur mit einem **speziellen Port**. Die offizielle SteamOS-Installation von Valve läuft **nicht**: Valve liefert nur Treiber für das Steam Deck und für einige AMD-PCs. Der Grafikchip der PS4 braucht eigene Treiber.

**Wichtig:** Jailbreak und Linux-Payload bleiben gleich. Lies zuerst [README.md](README.md) ab Abschnitt 0. Die Dateien für den normalen Weg stehen in [DATEIEN.md](DATEIEN.md).

---

## 1. Drei Wege zu Steam auf der PS4

| Weg | Was du bekommst | Aufwand | Empfehlung |
| --- | --- | --- | --- |
| **A. Steam auf psxitarch** | Steam mit Big Picture auf deinem vorhandenen System | 10 Minuten | **Beste Wahl** |
| **B. SteamOS-3.0-Port (Nazky)** | Echtes SteamOS 3, fertig eingerichtet | 1 bis 2 Stunden | Für Bastler |
| **C. Arch + SteamOS-Oberfläche (2026)** | Neues Arch mit Big Picture und KDE | 1 bis 3 Stunden | Neu, aber ungetestet |

Alle drei Wege brauchen dieselbe Hardware: gejailbreakte PS4, USB-Stick (USB 3.0), USB-Hub, Tastatur und Maus.

---

## 2. Was du erwarten kannst

Die PS4 ist kein Gaming-PC. Sie hat:

- 8 CPU-Kerne (AMD Jaguar, 1,6 GHz im Basismodell, 2,1 GHz in der Pro)
- eine Grafikeinheit mit GCN-Technik (bei der Pro etwas stärker)
- **8 GB Arbeitsspeicher, den sich CPU und Grafik teilen** (davon etwa 3,5 GB für Linux frei)

Das ist ungefähr die Klasse eines alten Laptops. Daraus folgt:

- **Kleine und mittlere Spiele** laufen gut: 2D-Spiele, Indie-Titel, ältere 3D-Spiele in 720p bis 1080p.
- **Große Spiele** laufen schlecht oder gar nicht. Rechne mit 20 bis 40 Bildern pro Sekunde bei niedrigen Einstellungen.
- **Vulkan** ist der einzige brauchbare Grafikweg. DirectX läuft nur über DXVK (DirectX 9 bis 11) oder VKD3D (DirectX 12).
- Der **Big-Picture-Modus** funktioniert, ist aber schwerfällig. Das Steam-Deck-Menü ist für schwache Hardware gebaut, die PS4 ist noch schwächer.
- **Bluetooth** funktioniert je nach Port oft nicht. Nimm einen USB-Hub für Tastatur und Maus.
- **Kein Ruhemodus.** Nach dem Ausschalten musst du Jailbreak und Payload neu starten.

---

## 3. Weg A: Steam auf psxitarch (empfohlen)

Du behältst dein System aus [README.md](README.md) und installierst nur Steam dazu. Das ist der kürzeste Weg und der stabilste.

### Schritt 1: System aktualisieren

Starte Linux und öffne ein Terminal.

```bash
sudo pacman -Syu
```

Das kann beim ersten Mal lange dauern. Bestätige alle Fragen mit `Enter`.

**Fehler bei der Signatur?** Dann ist der Schlüsselbund veraltet:

```bash
sudo pacman -Sy archlinux-keyring
sudo pacman-key --init
sudo pacman-key --populate archlinux
sudo pacman -Syu
```

**Fehler bei Spiegelservern?** Öffne `/etc/pacman.d/mirrorlist` und setze einen Server weiter oben, der zu dir passt (zum Beispiel einen deutschen).

> **Achtung:** Wenn `pacman` den Kernel oder `mesa` ersetzen will, brich die Installation mit `n` ab. Beide Pakete enthalten die PS4-Treiber. Die normalen Arch-Pakete haben sie nicht, danach bleibt der Bildschirm schwarz. Details unten in Abschnitt 7.

### Schritt 2: 32-Bit-Pakete einschalten

Steam braucht sie. Öffne die Paketliste:

```bash
sudo nano /etc/pacman.conf
```

Suche die Zeile `#[multilib]` und die Zeile darunter `#Include = /etc/pacman.d/mirrorlist`. Entferne bei **beiden** das `#` am Anfang. Speichern mit `Strg+O`, `Enter`, dann beenden mit `Strg+X`.

Danach:

```bash
sudo pacman -Syu
```

### Schritt 3: Steam installieren

```bash
sudo pacman -S steam
```

Das Paket ist groß (mehrere hundert MB). Nimm `ja` bei allen Fragen.

### Schritt 4: Steam starten

```bash
steam
```

Beim ersten Start lädt Steam ein Update. Danach meldest du dich mit deinem Steam-Konto an. Für den Konsolen-Modus:

```bash
steam -bigpicture
```

Alternativ: Steam starten, oben rechts auf **Big Picture** klicken.

### Schritt 5: Windows-Spiele erlauben

Standardmäßig startet Steam nur Linux-Spiele. Für Windows-Spiele:

1. **Steam → Einstellungen → Kompatibilität**
2. **Steam Play für alle anderen Titel aktivieren** einschalten
3. Als Version **Proton Experimental** wählen

Proton ist Valves Windows-Schicht. Sie nutzt DXVK und übersetzt DirectX nach Vulkan.

### Schritt 6: Startbefehl für Big Picture (optional)

Damit Steam beim Anmelden direkt im Konsolen-Modus startet, lege eine Datei an:

```bash
mkdir -p ~/.config/autostart
nano ~/.config/autostart/steam-bigpicture.desktop
```

Inhalt:

```ini
[Desktop Entry]
Type=Application
Name=Steam Big Picture
Exec=steam -bigpicture
X-GNOME-Autostart-enabled=true
```

Speichern, fertig.

---

## 4. Weg B: SteamOS-3.0-Port von Nazky (2022)

Das ist ein richtiges SteamOS 3 auf Arch-Basis, fertig mit Steam, DXVK, VKD3D, Lutris, Heroic und GameScope. Der Entwickler heißt **Nazky**. Der Port ist von 2022 und damit alt. Die Treiber sind von damals.

**Login:** Benutzer `nazky`, Passwort `toor`

**Download:** [ps4linux.com/steamos-3-ps4-nazky](https://ps4linux.com/steamos-3-ps4-nazky) (Link führt zu einem Sharehoster)

### Was du brauchst

| Punkt | Details |
| --- | --- |
| USB-Stick | 12 GB reichen zum Start, 100 GB oder mehr zum Spielen |
| Dateien | `Steam4PS.tar.xz`, `bzImage` (dein Modell), `initramfs.cpio.gz` |
| Format | FAT32 |
| Zubehör | USB-Hub, Tastatur, Maus |

Kernel und Initramfs nimmst du aus [DATEIEN.md](DATEIEN.md). Nur die Distribution ist anders.

### Schritt 1: Stick vorbereiten

1. Formatiere den Stick komplett als **FAT32**. Das löscht alle Daten.
2. Benenne `Steam4PS.tar.xz` in **`psxitarch.tar.xz`** um. Das Initramfs sucht genau diesen Namen.
3. Kopiere `bzImage`, `initramfs.cpio.gz` und `psxitarch.tar.xz` in das Hauptverzeichnis des Sticks.

### Schritt 2: Installieren

1. Stecke den Stick an die PS4. Stecke den Hub mit Tastatur und Maus an einen anderen USB-Anschluss.
2. Jailbreak die PS4 und lade den **Linux-Payload** mit **1 GB VRAM** (siehe [README.md](README.md) Abschnitt 5).
3. Nach dem Laden erscheint eine **Rescue Shell**. Tippe:

```bash
exec install-psxitarch.sh
```

4. Das Skript entpackt das System auf den Stick. Das dauert 20 bis 40 Minuten. Schalte die PS4 nicht aus.
5. Danach startet SteamOS. Wenn nicht, tippe:

```bash
exec start-psxitarch.sh
```

6. Melde dich mit `nazky` / `toor` an.

### Schritt 3: Auslagerungsdatei anlegen (wichtig)

Ohne Auslagerungsdatei stürzen Spiele oft ab. Im Terminal:

```bash
su
```

Passwort: `toor`

```bash
fallocate -l 8G /swapfile
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile
```

Dauerhaft machen:

```bash
nano /etc/fstab
```

Diese Zeile ans Ende:

```
/swapfile none swap sw 0 0
```

Speichern mit `Strg+O`, `Enter`, `Strg+X`.

### Bekannte Fehler und Lösungen

| Problem | Lösung |
| --- | --- |
| DualShock 4 steuert den Mauszeiger | In den Steam-Einstellungen auf **Trackpad** umstellen |
| Steam-Deck-Menü öffnet nicht | Steam Connect starten, Steam schließen, Deck-Menü neu starten |
| Schwarzer Bildschirm beim Start | Taste drücken. Sonst `Strg+Alt+F4`, dann `Strg+Alt+F7` |
| Tastatur geht in der Rescue Shell nicht | Falscher Kernel oder Payload passt nicht zum Initramfs. Nimm Kernel und Initramfs aus derselben Quelle |
| Installation findet den Stick nicht | Die Disk muss **MBR** haben, nicht GPT. Neu formatieren |
| Updates zerstören das System | Kernel, `mesa` und `linux-firmware` beim Update auslassen (siehe Abschnitt 7) |

---

## 5. Weg C: Arch mit SteamOS-Oberfläche (2026)

Im September 2026 hat **ErkkolaMaitohappo** ein neues Arch-Image für die PS4 veröffentlicht. Es startet in **Big Picture**, hat KDE Plasma, Firefox, PipeWire und die PS4-Treiber von DionKill.

- **Release:** [arch-ps4-aur-smth-fork, Tag v1.1+SteamOS](https://github.com/ErkkolaMaitohappo/arch-ps4-aur-smth-fork/releases/tag/v1.1%2Bsteamos)
- **Download:** [MEGA](https://mega.nz/file/qdElFBTK#_fAeylBQ-9CEQduDdZk1aGFIM7LWfaSss6iiGV82Ld4) — das Image ist größer als 2 GB und passt darum nicht auf GitHub
- **Login:** Benutzer `abc`, Passwort `abc`
- **Kernel:** möglichst aktuell (6.x, Longterm oder neuer)

Im Archiv liegt eine Datei **`how.it.work.txt`**. Lies sie zuerst. Sie erklärt den Aufbau des Images. Die Installation läuft über den gleichen Weg wie oben: Stick vorbereiten, Jailbreak, Linux-Payload, Rescue Shell, Installationsskript. Die Dateinamen können abweichen, darum halte dich an die Textdatei im Archiv.

**Einschränkungen laut Entwickler:** Bluetooth funktioniert im SteamOS-Modus wahrscheinlich nicht. Der Wechsel zurück auf den Desktop geht über das Beenden von Steam oder einen Doppelklick auf **Return to Gamemode**.

> Diesen Weg habe ich **nicht getestet**. Es gibt keine Anleitung mit geprüften Schritten. Nimm ihn nur, wenn du Fehler selbst lösen kannst.

---

## 6. SteamOS, psxitarch oder WinesapOS?

| Punkt | psxitarch + Steam | SteamOS 3.0 (Nazky) | Arch + SteamOS (2026) |
| --- | --- | --- | --- |
| Alter | 2021, aber gepflegt über Arch | 2022 | 2026 |
| Oberfläche | Desktop + Big Picture | SteamOS-Oberfläche | SteamOS-Oberfläche + KDE |
| Treiber | passend, getestet | alt | aktuell |
| Aufwand | klein | mittel | mittel bis groß |
| Risiko | klein | mittel | unbekannt |
| Für Anfänger | **ja** | nein | nein |

Für die meisten ist **Weg A** richtig. Du hast schon ein laufendes System. Steam darauf zu installieren ist eine Sache von Minuten.

---

## 7. Updates: was du nicht anfassen darfst

Der Grafiktreiber der PS4 ist kein normaler AMD-Treiber. Er ist gepatcht. Ein normales Update überschreibt ihn, und danach bleibt der Bildschirm schwarz oder die Grafik fällt auf Software-Rendering zurück.

Halte diese Pakete an:

- `linux` (der Kernel)
- `mesa`
- `linux-firmware`
- `libdrm`

**In Arch** trägst du sie in `/etc/pacman.conf` ein:

```ini
IgnorePkg = linux mesa linux-firmware libdrm
```

Danach `sudo pacman -Syu`. Die Pakete werden nicht mehr angefasst.

**Wenn das System schon kaputt ist:** Starte von einem zweiten Linux-Stick, hänge die Partition ein und installiere die alten Pakete aus `/var/cache/pacman/pkg/` neu:

```bash
sudo pacman -U /var/cache/pacman/pkg/mesa-*.pkg.tar.zst
```

**Besser:** Sichere den Stick vor jedem großen Update mit `dd` oder einem Image-Tool. Zurückspielen dauert Minuten, neu installieren Stunden.

---

## 8. Spiele und Controller

- **Proton-Version pro Spiel:** Rechtsklick auf das Spiel → **Eigenschaften → Kompatibilität**. Für alte Spiele oft `Proton 7.0` oder `Proton Experimental` besser als die neueste Version.
- **Startoptionen für schwache Hardware:**

```
PROTON_USE_WINED3D=0 DXVK_HUD=fps %command%
```

`DXVK_HUD=fps` zeigt die Bilder pro Sekunde oben links. Ohne diesen Wert siehst du nicht, ob das Spiel flüssig läuft.

- **Auflösung:** 1280×720 ist auf der PS4 meist die bessere Wahl als 1920×1080. Stelle sie im Spiel ein, nicht im System.
- **DualShock 4:** per USB-Kabel anschließen. Unter Steam: **Einstellungen → Controller → PlayStation-Konfigurationsunterstützung** einschalten.
- **GameScope** kann Spiele in ein Fenster mit fester Auflösung zwingen. Auf der PS4 ist der Nutzen klein, der Aufwand hoch. Lass es weg, wenn du es nicht brauchst.
- Welche Spiele laufen: siehe [SPIELE.md](SPIELE.md). Welche Konsolen-Emulatoren laufen: siehe [EMULATOREN.md](EMULATOREN.md).

---

## 9. Kurz zusammengefasst

1. Die offizielle SteamOS-Datei von Valve läuft **nicht** auf der PS4.
2. Es gibt Ports. Der älteste ist von 2022, der neueste von September 2026.
3. Der einfachste Weg: **Steam auf dein psxitarch installieren** (`sudo pacman -S steam`, dann `steam -bigpicture`).
4. Die PS4 ist schwach. Kleine Spiele laufen, große nicht.
5. Kernel und Grafiktreiber nie einfach aktualisieren.

---

## Quellen

- [ps4linux.com — SteamOS 3.0 für PS4 (Nazky)](https://ps4linux.com/steamos-3-ps4-nazky) — Anleitung, Login, Fehlerbehebungen
- [wololo.net — SteamOS 3.0 für PS4](https://wololo.net/2022/03/28/release-steamos-3-0-for-ps4-unofficial) — Release-Notiz
- [ErkkolaMaitohappo/arch-ps4-aur-smth-fork — v1.1+SteamOS](https://github.com/ErkkolaMaitohappo/arch-ps4-aur-smth-fork/releases/tag/v1.1%2Bsteamos) — neues Image, Download, Hinweise
- [ps4linux.com — WinesapOS 3 für PS4](https://ps4linux.com/winesap-os-3-ps4-release) — weitere SteamOS-Basis
- [DionKill — PS4 Linux Tutorial](https://dionkill.github.io/ps4-linux-tutorial/) — Treiber und Kernel

Alle Systeme sind fremde Werke. Rechte liegen bei den genannten Entwicklern. Nutzung auf eigene Gefahr. Keine Garantie und kein Support.
