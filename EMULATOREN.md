# Emulatoren auf der PS4 mit Linux

Auf Linux kannst du alte Konsolen mit Emulatoren spielen. Die PS4 hat aber nur einen schwachen Prozessor. Alte Systeme laufen sehr gut, neue Systeme schlecht.

> **Rechtlich:** Nutze nur Spiele und BIOS-Dateien, die du selbst besitzt. Lade keine ROMs aus dem Internet.

---

## Welche Programme brauchst du?

| Programm | Systeme |
| --- | --- |
| RetroArch | viele alte Systeme über „Cores“ (NES, SNES, Mega Drive, Game Boy, N64, PS1 und mehr) |
| DuckStation | PlayStation 1 |
| PPSSPP | PlayStation Portable |
| Mupen64Plus | Nintendo 64 |
| Dolphin | GameCube und Wii |
| PCSX2 | PlayStation 2 |
| Cemu | Wii U |
| RPCS3 | PlayStation 3 |

RetroArch bringt fast alle Cores selbst mit. Öffne den **Online Updater** und lade die Cores, die du brauchst. Die anderen Programme installierst du über den Paketmanager deiner Distribution oder als Flatpak.

---

## Was gut läuft

| System | Emulator | Ergebnis |
| --- | --- | --- |
| NES, SNES, Mega Drive, Master System | RetroArch | sehr gut, 60 FPS |
| Game Boy, Game Boy Color, Game Boy Advance | RetroArch | sehr gut, 60 FPS |
| Nintendo DS | RetroArch (melonDS) | gut, 60 FPS |
| PlayStation 1 | DuckStation | sehr gut, 60 FPS, auch höhere Auflösung |
| PlayStation Portable | PPSSPP | gut, 30 – 60 FPS |
| Nintendo 64 | Mupen64Plus | meist gut, schwere Spiele langsamer |
| Arcade (alte Automaten) | RetroArch (FBNeo, MAME) | gut bei alten Spielen |

Diese Systeme sind alt genug. Die PS4 schafft sie ohne Probleme, oft mit höherer Auflösung.

---

## Was teilweise läuft

| System | Emulator | Ergebnis |
| --- | --- | --- |
| PlayStation 2 | PCSX2 | gemischt: leichte Spiele laufen, schwere Spiele ruckeln |
| GameCube | Dolphin | leichte Spiele gut, schwere Spiele 20 – 40 FPS |
| Wii | Dolphin | ähnlich wie GameCube, oft zu langsam |
| Wii U | Cemu | einzelne Spiele mit Tricks (z. B. Super Mario 3D World mit 50 – 55 FPS) |

Hier hilft es, die Auflösung auf 720p zu senken und Vulkan zu nutzen.

---

## Was schlecht oder nicht läuft

| System | Emulator | Ergebnis |
| --- | --- | --- |
| PlayStation 3 | RPCS3 | 20 – 30 FPS, meist unspielbar |
| Nintendo Switch | Yuzu, Ryujinx | sehr schlecht: Zelda BotW 8 – 14 FPS, Mario Kart 8 etwa 20 FPS |
| Nintendo 3DS | Azahar | 20 – 30 FPS, viele Grafikfehler |
| PlayStation 4 | shadPS4 | nicht sinnvoll auf einer PS4 |
| PlayStation 5, Xbox | — | keine Chance |

Diese Emulatoren brauchen einen starken PC. Die PS4 ist zu langsam. Auch mit allen Tricks bleibt es bei Rucklern.

---

## Tipps für mehr Leistung

1. **Vulkan nutzen.** Fast jeder Emulator läuft damit schneller als mit OpenGL.
2. **Auflösung senken.** 720p oder die native Auflösung der Konsole reicht.
3. **Shader ausschalten.** Filter und Scanlines kosten viel Leistung.
4. **Nur ein Programm gleichzeitig.** Schließe Browser und Steam.
5. **Mehr VRAM.** Nach der Installation einen Payload mit 2 GB VRAM nutzen.
6. **Swap einrichten.** 4 GB Swap auf dem Stick helfen bei Abstürzen.
7. **PS4 Pro nutzen.** Sie ist deutlich schneller als die normale PS4.
8. **Spiele vom USB 3.0-Stick oder von einer SSD laden.** Das verkürzt die Ladezeiten.

---

## RetroArch starten

1. Installiere RetroArch:

```bash
sudo pacman -S retroarch     # Arch, Artix
sudo apt install retroarch   # Debian, Ubuntu
```

2. Starte RetroArch und öffne **Online Updater → Core Downloader**.
3. Lade zum Beispiel `Snes9x`, `Genesis Plus GX`, `Gambatte` oder `Mupen64Plus-Next`.
4. Lade ein Spiel über **Load Content**.
5. Stelle in **Settings → Video** den Treiber auf `vulkan`.

---

## Wichtig

Emulatoren auf der PS4 sind ein Hobby-Projekt. Teste jedes Spiel selbst. Manche Spiele laufen gut, obwohl sie in Listen als schlecht stehen, und umgekehrt.

## Quelle

- [Emulator-Tests: PS4 Linux Tutorial](https://dionkill.github.io/ps4-linux-tutorial/game-testing.html)
- [Psxitarch v3 mit vorinstallierten Emulatoren](https://ps4linux.com/psxitarch-v3-ps4-distro-release/)
