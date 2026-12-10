# Jailbreak für die PS4

Diese Seite erklärt, wie du deine PlayStation 4 jailbreakst. Danach kannst du Homebrew und Linux starten. Du brauchst keinen PC.

> **Wichtig:** Mache das nur mit deiner eigenen Konsole. Nutze kein PSN mit einer gejailbreakten PS4. Sony kann dein Konto oder die Konsole sperren.

---

## 1. Welche Firmware geht?

| Firmware | Jailbreak | Methode |
| --- | --- | --- |
| 4.50 – 11.00 | ja | Browser oder BD-J-Disc |
| 11.50 – 13.00 | ja | Browser oder BD-J-Disc |
| 13.02 – 13.52 | ja | nur Browser |
| 14.00 – 14.02 | ja (seit November 2026) | nur Browser, GoldHEN 2.4b18.13 oder neuer |
| über 14.02 | nein | keine öffentliche Methode |

Prüfe deine Version: **Einstellungen → System → Systeminformationen**.

**Schalte vorher die automatischen Updates aus.** Sonst installiert die PS4 eine neue Firmware und der Jailbreak ist weg: **Einstellungen → System → Automatische Downloads**.

---

## 2. Der Jailbreak ist nicht dauerhaft

Der Jailbreak ist *semi-tethered*:

- Im Ruhemodus bleibt er aktiv.
- Nach dem vollständigen Ausschalten musst du ihn neu starten.
- Ein Neustart dauert nur eine Minute.

---

## 3. Jailbreak über den Browser (empfohlen)

1. **DNS ändern:** Einstellungen → Netzwerk → Internetverbindung einrichten → **Benutzerdefiniert** → IP automatisch → DHCP nicht angeben → DNS **manuell** → primär `62.210.38.117`.
2. **Benutzerhandbuch öffnen:** Einstellungen → Benutzerhandbuch. Statt der Anleitung öffnet sich jetzt eine Exploit-Seite.
3. **Firmware wählen** und **GoldHEN** starten (2.4b18.13 oder neuer).
4. **Warten.** Der Bildschirm kann kurz schwarz werden oder hängen. Das ist normal.
5. **Fertig.** Eine Meldung zeigt, dass GoldHEN läuft. Du hast jetzt Debug-Einstellungen, FTP und den Payload-Loader.

### Wenn die DNS nicht funktioniert

Manche Internetanbieter blockieren fremde DNS-Server. Öffne dann den Browser und gehe direkt zu einer dieser Seiten:

- [webkitty.arabpixel.net](http://webkitty.arabpixel.net/) — Firmware 4.50 – 14.02
- [karo218.ir](https://karo218.ir/) — Firmware 5.05 – 14.02

Wähle dort deine Firmware und starte den Exploit.

---

## 4. Andere Methoden

| Methode | Wann sinnvoll |
| --- | --- |
| BD-J (Blu-ray-Disc) | Wenn der Browser nicht funktioniert. Du brauchst einen Blu-ray-Brenner. |
| PPPwn | Über ein Netzwerkkabel zwischen PS4 und PC. Funktioniert auch, ist aber unzuverlässig. |
| Spielstand-Exploit (Lua) | Über eine bestimmte Spiel-Demo. Umständlich. |

Der Browser ist der einfachste Weg. Nutze die anderen Methoden nur, wenn er bei dir nicht klappt.

---

## 5. Nach dem Jailbreak

- **Offline nutzen:** Öffne die Exploit-Seite einmal mit Internet. Der Cache bleibt gespeichert. Danach funktioniert sie auch ohne Netz.
- **FTP:** GoldHEN hat einen FTP-Server auf Port `2121`. Damit kopierst du Dateien auf die PS4.
- **Payloads:** Lege sie in `/data/payloads/` und starte sie über GoldHEN (`Utilities → PayLoad → LaunchPad`).
- **Linux:** Lade den Linux-Payload mit **1 GB VRAM** für die erste Installation. Siehe [README.md](README.md).

---

## 6. Häufige Probleme

| Problem | Lösung |
| --- | --- |
| Seite lädt nicht | DNS falsch, oder der Anbieter blockiert sie. Nutze die direkte Adresse im Browser. |
| Kernel Panic / Neustart | Normal. Starte den Exploit noch einmal. Mehr als drei Versuche helfen selten. |
| Nach dem Neustart kein GoldHEN | Der Jailbreak ist semi-tethered. Starte den Exploit erneut. |
| Firmware wurde aktualisiert | Jailbreak ist weg. Ein Downgrade ist nur mit einem früheren Backup möglich. |
| Schwarzers Bild bei Linux | Falscher Kernel für dein Modell. Siehe [README.md](README.md). |

---

## Quellen

- [ConsoleMods Wiki — PS4 Standard Jailbreak](https://consolemods.org/wiki/PS4:Standard_Jailbreak)
- [ConsoleMods Wiki — Exploit Chart](https://consolemods.org/wiki/PS4:Exploit_Chart)
- [GoldHEN Releases](https://github.com/GoldHEN/GoldHEN/releases)
