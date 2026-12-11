# Steam und SteamOS auf der Nintendo Switch

**Kurz:** SteamOS läuft **nicht** auf einer Nintendo Switch. Die Switch hat einen **ARM-Prozessor**, SteamOS ist für **x86-PCs** gebaut. Es gibt keine Treiber und keine fertige Installation.

**Aber:** Steam-Spiele auf der Switch sind möglich. Es gibt zwei brauchbare Wege:

1. **Streamen vom PC** (empfohlen): Moonlight oder Steam Link. Die Spiele laufen auf deinem PC, die Switch zeigt nur das Bild.
2. **Linux auf der Switch**: Ubuntu mit der Steam-ARM-Version und einem Übersetzer für x86-Programme. Das ist Bastelarbeit.

Diese Seite erklärt beides, mit Schritten, Grenzen und Risiken.

---

## 1. Warum SteamOS nicht geht

| Punkt | SteamOS (Steam Deck) | Nintendo Switch |
| --- | --- | --- |
| Prozessor | AMD Zen 2, **x86-64** | NVIDIA Tegra X1, **ARM (aarch64)** |
| Grafik | AMD RDNA 2, Vulkan 1.3 | NVIDIA Maxwell, Vulkan 1.2 |
| Arbeitsspeicher | 16 GB | 4 GB (geteilt mit Grafik) |
| System | SteamOS 3 (Arch Linux) | Horizon OS (Nintendo) |

Programme für x86 laufen nicht auf ARM. Jedes Windows- und Linux-Spiel müsste erst übersetzt werden. SteamOS bringt dafür nichts mit, und Valve liefert keine Switch-Treiber.

Die offizielle Aussage der Switchroot-Entwickler (die Linux auf die Switch bringen): Steam und andere x86-Programme laufen **nicht** nativ. Nur über einen Übersetzer, und der ist langsam.

---

## 2. Welche Switch geht überhaupt?

Nur die **ersten Modelle** lassen sich freischalten. Der Fehler sitzt im Boot-ROM (Exploit „Fusée Gelée") und ist nicht patchbar.

| Modell | Freischalten möglich? |
| --- | --- |
| Switch V1, 2017 bis Mitte 2018 (unpatched) | **ja** |
| Switch V1, später (patched) | nein |
| Switch Lite | nein |
| Switch OLED | nein |
| Switch 2 | nein (Stand Dezember 2026) |

**Prüfen:** Seriennummer auf [ismyswitchpatched.com](https://ismyswitchpatched.com/) eingeben, oder die RCM-Methode testen (Jig in den rechten Joy-Con-Schacht, Volume+ und Power). Wenn die Konsole in den RCM-Modus geht, ist sie freischaltbar.

**Risiko:** Mit angepasster Software kann Nintendo deine Konsole für Online-Dienste sperren. Nutze Online-Spiele nur mit dem originalen System, oder besser: gar nicht mit Custom Firmware.

---

## 3. Weg 1: Streamen vom PC (empfohlen)

Das ist der Weg, den fast alle nutzen. Dein PC rechnet, die Switch ist Bildschirm und Controller. Volle Grafik, alle Spiele, kein Linux.

### Was du brauchst

- Eine freigeschaltete Switch mit Homebrew-Menü (Atmosphère und hbmenu)
- Einen PC im **gleichen Netzwerk**, am besten per LAN-Kabel
- Gutes WLAN: 5 GHz, nah am Router. 2,4 GHz reicht nicht für 1080p
- Auf dem PC: **Sunshine** (Open Source) oder NVIDIA GameStream

### Schritt 1: PC vorbereiten

1. Installiere [Sunshine](https://github.com/LizardByte/Sunshine/releases) auf dem PC.
2. Öffne `https://localhost:47990` im Browser und lege ein Passwort fest.
3. Füge deine Spiele hinzu (Sunshine findet Steam meist automatisch).
4. Starte das Spiel einmal normal, damit alle Einstellungen fertig sind.

### Schritt 2: Moonlight auf die Switch

1. Lade die neueste Version von [Moonlight-Switch](https://github.com/XITRIX/Moonlight-Switch/releases) herunter (die Datei für Switch 1).
2. Benenne sie in **`Moonlight-Switch.nro`** um.
3. Kopiere sie auf die SD-Karte nach `sdcard:/switch/Moonlight-Switch/`.
4. Starte das Homebrew-Menü über **Title Redirection**, damit die App den vollen Arbeitsspeicher bekommt.
5. Starte Moonlight.

### Schritt 3: Verbinden

1. Moonlight zeigt deinen PC in der Liste. Wenn nicht: IP-Adresse von Hand eingeben.
2. Die Switch zeigt eine **PIN**.
3. Gib die PIN in Sunshine im Browser ein.
4. Wähle das Spiel und starte es.

### Einstellungen

| Einstellung | Wert |
| --- | --- |
| Auflösung | 1280×720 bei WLAN, 1920×1080 nur mit sehr gutem 5-GHz-WLAN |
| Bilder pro Sekunde | 60 |
| Bitrate | 15 bis 25 Mbit/s im WLAN, 40 Mbit/s per LAN-Adapter |
| Codec | HEVC, wenn die Switch im Dock steht |

**Tipp aus der Anleitung von Moonlight-Switch:** Für 1080p mit hoher Bitrate musst du CPU und GPU der Switch übertakten. Das geht mit Sys-Clk. Es kostet Akku und macht die Konsole warm.

### Weg 1b: Android auf der Switch

Alternativ kannst du [LineageOS für die Switch](https://wiki.switchroot.org/) installieren. Dann läuft die offizielle **Steam-Link-App** aus dem Play Store. Das ist bequemer als Moonlight, aber du brauchst eine zweite SD-Karte oder eine eigene Partition.

---

## 4. Weg 2: Linux auf der Switch mit Steam

Hier läuft echtes Linux auf der Konsole. Steam startet, sehen aber nicht wie SteamOS aus, und die Spiele laufen über einen Übersetzer.

### Was du bekommst

- Ubuntu (L4T, von NVIDIA für den Tegra-Chip) mit KDE oder GNOME
- Steam als **ARM64-Version** von Valve
- **Box64** als Übersetzer für x86-Programme
- optional **Switchdeck**: ein Projekt, das den Steam-Game-Mode auf der Switch einrichtet

### Was du nicht bekommst

- SteamOS. Es bleibt bei Ubuntu mit Steam-Fenster.
- Gute Leistung. Der Tegra X1 ist von 2015 und hat 4 GB Arbeitsspeicher.
- Einfache Installation. Rechne mit einigen Stunden und mehreren Versuchen.

### Die Schritte in Kurzform

1. **Switch freischalten** und **Hekate** als Bootloader einrichten (siehe Switchroot-Wiki).
2. **SD-Karte partitionieren**: mindestens 32 GB für Linux, der Rest bleibt für Switch-Spiele.
3. **L4T-Ubuntu-Image** auf die Linux-Partition schreiben. Die aktuellen Images und Anleitungen stehen im [Switchroot-Wiki](https://wiki.switchroot.org/wiki/linux/l4t-ubuntu-noble-installation-guide).
4. **Erster Start** über Hekate: `Launch → Linux`. Die Einrichtung fragt nach Benutzer und Passwort.
5. **L4T-Megascript** starten. Das Skript installiert Treiber, Programme und auf Wunsch Steam und Box64.
6. **Steam starten.** Beim ersten Start meldet es sich an und lädt Updates. Das dauert auf der Switch lange.
7. **Spiel starten.** Wenn ein Spiel nicht startet, liegt es meist am Übersetzer, nicht an Steam.

### Switchdeck

[Switchdeck](https://github.com/SildurFX/Switchdeck) richtet den Steam-Game-Mode mit Big Picture ein. Es macht drei Dinge, die du sonst von Hand machen müsstest:

- Es setzt den Steam-Client auf eine ältere Version zurück. Neuere Versionen stürzen auf dem Tegra-Chip mit einem „illegal instruction" ab.
- Es tauscht DXVK und VKD3D gegen angepasste Versionen. Der Tegra-Chip kann nur Vulkan 1.2.
- Es legt Startbefehle für Spiele an.

Auch damit gilt: wenige Spiele, viel Geduld, keine Garantie.

### Bekannte Probleme

| Problem | Ursache und Lösung |
| --- | --- |
| Steam startet nicht | Falsche Steam-Version. Nutze die ARM64-Beta oder Switchdeck |
| Spiel stürzt beim Start ab | Box64 kommt mit dem Spiel nicht klar. Andere Box64-Version oder anderes Spiel testen |
| Sehr wenige Bilder pro Sekunde | Normal. Übertakten hilft etwas, kostet Akku |
| Kein Ton | Bei Ubuntu auf der Switch ein bekanntes Problem. Prüfe die Ausgabe in den Toneinstellungen |
| Bildschirm bleibt schwarz nach dem Start | Falsches Image oder falsche Partition. Boote über Hekate neu |
| Akku leer über Nacht | Linux schläft auf der Switch nicht richtig. Konsole ausschalten, nicht zuklappen |

---

## 5. Was ist besser?

| Weg | Aufwand | Leistung | Spieleauswahl | Empfehlung |
| --- | --- | --- | --- | --- |
| Moonlight (Streamen) | 30 Minuten | volle PC-Leistung | deine ganze Bibliothek | **ja** |
| Android + Steam Link | 1 bis 2 Stunden | volle PC-Leistung | deine ganze Bibliothek | ja, wenn du Android willst |
| Linux + Steam + Box64 | viele Stunden | niedrig | wenige, alte Spiele | nur für Bastler |
| SteamOS | — | — | — | **nein** |

**Fazit:** SteamOS auf der Switch geht nicht. Steam-Spiele auf der Switch gehen gut — aber gestreamt, nicht installiert.

---

## 6. Rechtliches

- Das Freischalten der eigenen Konsole ist in vielen Ländern erlaubt, Garantie und Online-Dienste können aber wegfallen.
- Nintendo kann Konsolen mit Custom Firmware für Online-Dienste sperren.
- Diese Anleitung beschreibt keine Raubkopien. Nutze nur Spiele, die du gekauft hast.
- Alle genannten Programme sind fremde Werke. Rechte liegen bei den Entwicklern.

---

## Quellen

- [Switchroot Wiki — FAQ](https://wiki.switchroot.org/wiki/faq) — warum Steam nicht nativ läuft, Box64, Grenzen
- [Switchroot Wiki — L4T Ubuntu Noble](https://wiki.switchroot.org/wiki/linux/l4t-ubuntu-noble-installation-guide) — Installation von Linux
- [Moonlight-Switch (XITRIX)](https://github.com/XITRIX/Moonlight-Switch) — Streaming-App für die Switch
- [Sunshine](https://github.com/LizardByte/Sunshine) — Streaming-Server für den PC
- [Switchdeck (SildurFX)](https://github.com/SildurFX/Switchdeck) — Steam-Game-Mode auf der Switch
- [XDA — Proton auf der Switch](https://www.xda-developers.com/proton-running-on-a-nintendo-switch-convinced-me-my-next-handheld-wont-be-x86) — Bericht von 2026 über den Stand
- [Steam Deck HQ — Steam Game Mode auf der Switch](https://steamdeckhq.com/news/steam-game-mode-nintendo-switch-proton-11-arm) — Meldung vom April 2026

Ich habe keinen dieser Wege selbst getestet. Die Schritte kommen aus den genannten Quellen. Nutzung auf eigene Gefahr.
