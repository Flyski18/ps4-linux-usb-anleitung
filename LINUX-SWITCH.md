# Video: Linux auf der Nintendo Switch

**Das Video:** „Linux auf der Nintendo Switch" — 10 Minuten 27 Sekunden, deutsch gesprochen, 1920×1080.
Diese Seite enthält alle Kapitel mit Zeitmarke und den kompletten Text zum Nachlesen.

**Das Video als Datei:** [switch-linux-erklaert.mp4 im Release `videos-2026-12`](https://github.com/Flyski18/ps4-linux-usb-anleitung/releases/tag/videos-2026-12) — 28 MB, MP4, H.264.

> **Hinweis:** Große Videodateien liegen bei GitHub im Release, nicht im Quelltext des Repositories. Der Inhalt steht zusätzlich vollständig auf dieser Seite. So findest du alles, auch ohne das Video zu öffnen.

---

## Kapitel

| Zeit | Kapitel | Worum es geht |
| --- | --- | --- |
| 0:00 | Intro | Was du lernst, was nicht geht |
| 0:33 | Zwei Systeme auf einer Karte | Linux auf der SD-Karte, Switch-System bleibt |
| 1:04 | Welche Switch geht? | Nur V1, unpatched; Lite, OLED und Switch 2 nicht |
| 1:44 | Was du riskierst | Garantie, Online-Sperre |
| 2:09 | Was du brauchst | SD-Karte, PC, Jig, Kabel |
| 2:39 | Schritt 1: Hekate | RCM, Payload, Sicherung von sysNAND |
| 3:11 | Schritt 2: Karte partitionieren | Linux-Partition, Rest FAT32 |
| 3:40 | Schritt 3: Ubuntu aufspielen | L4T-Image mit Etcher schreiben |
| 4:11 | Schritt 4: Erster Start | Launch → Linux, Benutzer anlegen |
| 4:39 | Schritt 5: Megascript | Treiber, WLAN, Ton, Steam |
| 5:07 | Was in der Switch steckt | Tegra X1, 4 GB, Maxwell |
| 5:38 | Was gut läuft | Desktop, alte Spiele, Emulatoren |
| 6:13 | Was nicht läuft | Neue Spiele, PS2, SteamOS, Windows |
| 6:41 | Steam mit Box64 | ARM64-Steam, Switchdeck |
| 7:19 | Realistische Erwartung | Alte Spiele, unter 30 FPS |
| 7:46 | Android | LineageOS, Steam Link |
| 8:10 | Der beste Weg: streamen | Sunshine und Moonlight |
| 8:42 | Bekannte Probleme | Ton, Akku, schwarzer Bildschirm |
| 9:13 | Fazit | Alles in fünf Sätzen |
| 9:52 | Repository | Wo alles steht |

---

## Der Text zum Nachlesen

### 0:00 — Intro

Hallo. In diesem Video erkläre ich dir, wie du auf einer Nintendo Switch Linux startest. Wir gehen durch sechs Themen: welche Switch überhaupt geht, die Vorbereitung der SD-Karte, die Installation von Ubuntu, was die Hardware leistet, Steam mit dem Übersetzer Box64 und den einfacheren Weg über Streaming. Du brauchst kein Linux-Wissen. Jeder Schritt kommt in der Reihenfolge, in der du ihn brauchst. Und ich sage dir vorher klar, was nicht geht.

### 0:33 — Zwei Systeme auf einer Karte

Linux liegt auf einer eigenen Partition der SD-Karte. Das Nintendo-System bleibt unverändert, deine Switch-Spiele und Spielstände werden nicht angefasst. Du hast also zwei Welten auf einer Konsole. Startest du die Switch normal, ist alles wie immer. Schaltest du sie über den Bootloader **Hekate** ein und wählst Linux, startet ein volles Ubuntu mit Desktop.

### 1:04 — Welche Switch geht?

Nur die ersten Modelle, also **V1 von 2017 bis Mitte 2018**, und nur die **unpatched** Variante. Der Fehler sitzt im Boot-ROM und lässt sich nicht patchen. Die Lite, die OLED und die Switch 2 gehen nicht. Prüfe deine Seriennummer auf [ismyswitchpatched.com](https://ismyswitchpatched.com/). Oder teste direkt, ob die Konsole in den RCM-Modus geht: Jig in den rechten Joy-Con-Schacht, dann Volume+ und Power. Wenn der Bildschirm schwarz bleibt und der PC sie erkennt, ist sie freischaltbar.

### 1:44 — Was du riskierst

Das Freischalten der eigenen Konsole ist in vielen Ländern erlaubt, die Garantie kann aber wegfallen. Nintendo kann eine Konsole mit angepasster Software für Online-Dienste sperren. Spiel also nie mit Custom Firmware online, und nutze nur Spiele, die du gekauft hast. Alles auf eigene Gefahr.

### 2:09 — Was du brauchst

- Switch V1, unpatched
- microSD mit mindestens 64 GB, besser 128 GB, Kennzeichnung A1 oder A2
- PC mit Kartenleser
- RCM-Jig oder gebogene Büroklammer
- USB-Kabel von der Switch zum PC

Nimm eine schnelle Karte. Linux von einer langsamen Karte fühlt sich an wie ein alter Laptop.

### 2:39 — Schritt 1: Hekate einrichten

1. Lade **TegraRcmGUI** auf den PC und **Hekate** auf die SD-Karte.
2. Schalte die Switch in den RCM-Modus und verbinde sie mit dem PC.
3. Sende den Payload. Hekate erscheint.
4. Mache eine Sicherung von **sysNAND** und **PRODINFO**, bevor du partitionierst.

Diese Sicherung ist deine Versicherung, wenn etwas schiefgeht. Bewahre sie an zwei Orten auf.

### 3:11 — Schritt 2: Karte partitionieren

In Hekate: **Tools → Partition SD Card**.

| Partition | Größe | Dateisystem | Inhalt |
| --- | --- | --- | --- |
| 1 | 32 GB oder mehr (bei großer Karte 60 GB) | EXT4 | Linux |
| 2 | Rest | FAT32 | Nintendo-System, Spiele, Homebrew |

**Achtung:** Die Karte wird dabei komplett gelöscht. Kopiere vorher alles Wichtige herunter.

### 3:40 — Schritt 3: Ubuntu aufspielen

1. Lade das aktuelle **L4T-Ubuntu-Image** von [wiki.switchroot.org](https://wiki.switchroot.org/wiki/linux/l4t-ubuntu-noble-installation-guide).
2. Schreibe das Image mit **Balena Etcher** auf die **Linux-Partition** — nicht auf die FAT32-Partition.
3. Öffne die Karte danach mit **GParted** und ziehe die Linux-Partition auf die volle Größe.

Ohne den letzten Schritt hast du nur die paar Gigabyte aus dem Image.

### 4:11 — Schritt 4: Der erste Start

1. SD-Karte in die Switch, Hekate öffnen.
2. **Launch → Linux**.
3. Der erste Start dauert 3 bis 10 Minuten. Der Bildschirm bleibt lange schwarz, das ist normal.
4. Benutzer, Passwort und Zeitzone einrichten, dann einmal neu starten.

Ab jetzt brauchst du den PC nicht mehr.

### 4:39 — Schritt 5: Das Megascript

Das **L4T-Megascript** installiert Treiber und Programme, die du sonst einzeln zusammensuchen müsstest: WLAN, Ton, Bluetooth, Browser und viele Werkzeuge. Auf Wunsch installiert es auch Steam und den Übersetzer Box64. Ohne dieses Skript bleiben Ton und WLAN bei vielen Installationen stumm, deshalb ist es Pflicht.

### 5:07 — Was in der Switch steckt

| Teil | Wert |
| --- | --- |
| Prozessor | NVIDIA Tegra X1, ARM, 8 Kerne, 2015 |
| Arbeitsspeicher | 4 GB, geteilt mit der Grafik |
| Grafik | NVIDIA Maxwell, Vulkan 1.2 |

Das ist ungefähr die Klasse eines alten Handys. Für einen Desktop reicht das, für neue PC-Spiele nicht.

### 5:38 — Was gut läuft

- Desktop mit Browser, YouTube und LibreOffice, solange du nicht zwanzig Tabs öffnest
- Alte Spiele für ARM: SuperTuxKart, OpenTTD, Doom
- Emulatoren: RetroArch (NES, SNES, Mega Drive), DuckStation (PlayStation 1), PPSSPP (PlayStation Portable)
- Game Boy Advance mit 60 Bildern pro Sekunde

### 6:13 — Was nicht läuft

- Neue PC-Spiele: gar nicht oder unter 20 Bildern pro Sekunde
- PlayStation 2 und GameCube: nur leichte Titel
- Switch-Spiele im Emulator: auf der Switch kaum brauchbar
- SteamOS und Windows: nein

Wer dir etwas anderes verspricht, hat es nicht ausprobiert.

### 6:41 — Steam mit Box64

Steam gibt es offiziell als **ARM64-Version**, die startet auf der Switch. Das Problem sind die Spiele: Sie sind für x86 gebaut. Der Übersetzer **Box64** übersetzt sie im laufenden Betrieb, und das kostet viel Leistung. Das Projekt **Switchdeck** richtet den Game-Mode mit Big Picture ein und tauscht DXVK und VKD3D gegen angepasste Versionen. Neuere Steam-Versionen stürzen auf dem Tegra-Chip ab, Switchdeck setzt deshalb eine ältere Version ein.

### 7:19 — Realistische Erwartung

Nur alte und kleine Spiele, und auch die oft unter 30 Bildern pro Sekunde. Half-Life 2 und Portal laufen gerade so, mit niedriger Auflösung. Der erste Start dauert sehr lange. Das ist kein Steam Deck und wird keins.

### 7:46 — Android auf der Switch

**LineageOS** von Switchroot kommt auf eine eigene Partition, mit Play Store und der offiziellen **Steam-Link-App**. Damit streamst du deine PC-Spiele, ohne Linux zu installieren. Ton und App-Auswahl sind besser als unter Ubuntu. Auch Android läuft nur auf der Switch V1.

### 8:10 — Der beste Weg: streamen

Installiere **Sunshine** auf deinem PC und **Moonlight** auf der Switch. Der PC rechnet, die Switch zeigt nur das Bild. Das dauert etwa 30 Minuten, und du bekommst die volle Leistung deines PCs und deine ganze Bibliothek.

| Einstellung | Wert |
| --- | --- |
| Auflösung | 1280×720 |
| Bilder pro Sekunde | 60 |
| Bitrate | 15 bis 25 Mbit/s im WLAN |

Das funktioniert sogar ohne Linux, mit dem normalen System. Details: [SWITCH.md](SWITCH.md).

### 8:42 — Bekannte Probleme

| Problem | Lösung |
| --- | --- |
| Kein Ton | Ausgabe in den Toneinstellungen prüfen |
| Akku über Nacht leer | Linux schläft nicht richtig, Konsole ausschalten |
| Schwarzer Bildschirm | Falsches Image oder falsche Partition, über Hekate neu booten |
| Wenige Bilder pro Sekunde | Übertakten mit Sys-Clk hilft, kostet Akku und macht warm |

### 9:13 — Fazit

1. Nur die Switch V1, unpatched, geht — mit RCM und Hekate.
2. Teile die SD-Karte: Linux nach vorn, FAT32 nach hinten.
3. Schreibe L4T Ubuntu auf die Linux-Partition und starte danach das Megascript.
4. Steam läuft nur mit Box64, und nur wenige alte Spiele.
5. Zum Spielen streamst du lieber mit Moonlight.

Linux auf der Switch ist ein schönes Bastelprojekt, kein Ersatz für einen PC.

---

## Rechtliches

- Das Freischalten der eigenen Konsole ist in vielen Ländern erlaubt, Garantie und Online-Dienste können aber wegfallen.
- Nintendo kann Konsolen mit Custom Firmware für Online-Dienste sperren.
- Diese Anleitung beschreibt keine Raubkopien. Nutze nur Spiele, die du gekauft hast.
- Alle genannten Programme sind fremde Werke. Rechte liegen bei den Entwicklern.

## Quellen

- [Switchroot Wiki — L4T Ubuntu Noble](https://wiki.switchroot.org/wiki/linux/l4t-ubuntu-noble-installation-guide)
- [Switchroot Wiki — FAQ](https://wiki.switchroot.org/wiki/faq)
- [Moonlight-Switch](https://github.com/XITRIX/Moonlight-Switch)
- [Sunshine](https://github.com/LizardByte/Sunshine)
- [Switchdeck](https://github.com/SildurFX/Switchdeck)

Ich habe diese Wege nicht selbst getestet. Die Schritte kommen aus den genannten Quellen. Nutzung auf eigene Gefahr.
