# Spiele auf der PS4 mit Linux

Auf der PS4 gibt es zwei Welten. Du wählst beim Start, welche du nutzt:

| System | Was läuft |
| --- | --- |
| Normales PS4-System | Deine PS4-Spiele, Disc und digital |
| Linux vom USB-Stick | Steam und PC-Spiele, Emulatoren |

**Deine PS4-Spiele bleiben erhalten.** Die Linux-Installation liegt auf dem Stick. Die interne Festplatte wird nicht verändert. Starte die PS4 normal, und deine Spiele und Spielstände sind da.

> Online-Spiele brauchen PSN. Mit einer gejailbreakten Konsole kann Sony dein Konto oder die Konsole sperren. Offline spielen ist sicher.

---

## Was auf Linux gut läuft

Die PS4 hat einen schwachen Prozessor (8 kleine Jaguar-Kerne). Kleine und alte Spiele laufen gut, neue schwere Spiele nicht.

### Sehr gut (60 FPS)

| Spiel | FPS |
| --- | --- |
| Half-Life 2 | 60 – 150 |
| Hollow Knight | 60 |
| Dead Cells | 60 |
| Ori and the Blind Forest | 60 |
| Papers, Please | 60 |
| Vampire Survivors | 60 |
| Metal Gear Rising: Revengeance | 60 |
| Silent Hill Homecoming | 60 |
| Superliminal | 60 |
| The Stanley Parable | 60 |
| Crusader Kings 2 | 60 |
| Street Fighter V | 60 |
| Deltarune | 30 (Spielmaximum) |

### Gut (50 – 60 FPS)

| Spiel | FPS |
| --- | --- |
| Counter-Strike: Global Offensive | 40 – 50 |
| Dota 2 | ~60 |
| Team Fortress 2 | 50 – 60 |
| Garry's Mod | 60+ |
| Left 4 Dead 2 | 50 – 60 |
| Borderlands 2 | 40 – 60 |
| Far Cry 3 | 50 – 60 |
| Mafia 2 | 50 – 60 |
| Tomb Raider (2013) | 50 – 60 |
| Stray | 50 – 60 |
| Assetto Corsa | 60+ |
| Trackmania | 50 – 60 |
| Snowrunner | stabil |
| Path of Exile | 20 – 60 |

---

## Was schlecht läuft

Diese Spiele starten, sind aber zu langsam oder haben Grafikfehler:

| Spiel | Problem |
| --- | --- |
| GTA V | 20 – 40 FPS, starke Ruckler |
| Doom (2016) | 22 – 32 FPS |
| Dying Light | sehr niedrige FPS |
| Battlefield 1 | 20 – 40 FPS, im Multiplayer unspielbar |
| Call of Duty: Black Ops 2 und 3 | 20 – 40 FPS |
| Shadow of the Tomb Raider | 20 – 40 FPS |
| Resident Evil 7 und Village | 20 FPS, Grafikfehler, Abstürze |
| Control | 20 – 40 FPS, Grafikfehler |
| Detroit: Become Human | 20 – 40 FPS, Abstürze |
| Cyberpunk 2077 | nicht spielbar |

---

## Was nicht läuft

| Spiel oder Gruppe | Grund |
| --- | --- |
| Diablo IV | stürzt sofort ab |
| GTA IV | Vulkan-Fehler, stürzt ab |
| GTA San Andreas | startet nicht |
| Honkai: Star Rail | zerstört die Eingabe, Neustart nötig |
| Spiele mit Unreal Engine 5 | laufen nicht |
| Apex Legends, Overwatch 2, Valorant | Anti-Cheat blockiert Linux |

Anti-Cheat ist ein grundsätzliches Problem. Es lässt sich nicht mit Einstellungen lösen. Solche Spiele laufen nur auf dem normalen PS4-System.

---

## Tipps für mehr Leistung

1. **Mehr VRAM:** Nimm nach der Installation einen Payload mit 2 GB VRAM. Beim ersten Start brauchst du 1 GB.
2. **Swap einrichten:** 4 GB Swap auf dem Stick helfen bei Abstürzen durch zu wenig Arbeitsspeicher.
3. **Browser schließen:** Jedes offene Programm kostet Speicher.
4. **Proton wechseln:** Teste Proton Experimental und Proton GE. Manche Spiele laufen nur mit einer Version.
5. **30 FPS begrenzen:** Ein festes Limit läuft ruhiger als schwankende FPS. MangoHUD kann das.
6. **Niedrige Grafik:** 1080p und niedrige Texturen sind auf der PS4 normal.
7. **USB 3.0:** Ein schneller Stick oder eine SSD am USB-Port laden deutlich schneller.

---

## PS4-Spiele weiter spielen

1. Linux herunterfahren.
2. PS4 normal starten.
3. Falls nötig, den Jailbreak wieder laden ([JAILBREAK.md](JAILBREAK.md)).
4. Deine PS4-Spiele starten wie immer.

Du musst nichts neu installieren. Beide Systeme nutzen nur ihre eigene Speicherfläche.

---

## Quelle

- [Spieletests: PS4 Linux Tutorial](https://dionkill.github.io/ps4-linux-tutorial/game-testing.html)

Die Werte kommen aus Tests anderer Nutzer. Deine Ergebnisse können abweichen. Eine PS4 Pro ist schneller als eine normale PS4.
