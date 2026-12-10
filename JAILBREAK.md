# Jailbreak für die PS4

Diese Seite zeigt Schritt für Schritt, wie du deine PlayStation 4 jailbreakst. Danach kannst du Homebrew und Linux starten. Du brauchst keinen PC.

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

---

## 2. Schritt für Schritt — was du auf dem Bildschirm siehst

So sieht der ganze Weg aus. Die Menünamen können je nach Firmware und Sprache leicht anders heißen.

| Schritt | Was du machst | Was du siehst |
| --- | --- | --- |
| 1 | Starte die PS4 und öffne **Einstellungen → System → Systeminformationen** | Eine Zeile wie `Systemsoftware 11.00`. Das ist deine Firmware. |
| 2 | Öffne **Einstellungen → System → Automatische Downloads** | Schalter für Systemsoftware und Spiele. **Alle ausschalten.** |
| 3 | Öffne **Einstellungen → Netzwerk → Internetverbindung einrichten** | Auswahl `Einfach` oder `Benutzerdefiniert`. Wähle **Benutzerdefiniert**. |
| 4 | WLAN oder LAN wählen, dann `IP-Adresse: Automatisch` und `DHCP-Hostname: Nicht angeben` | Die nächste Seite fragt nach dem DNS. |
| 5 | `DNS-Einstellungen: Manuell` → `Primärer DNS: 62.210.38.117` → sekundär leer lassen | Die PS4 fragt nach MTU und Proxy. Beides auf `Automatisch` lassen. |
| 6 | `Internetverbindung testen` | `Verbunden` erscheint. Der Test kann bei gesperrten DNS-Servern fehlschlagen. |
| 7 | Öffne **Einstellungen → Benutzerhandbuch** | Statt der Anleitung öffnet sich eine Webseite mit einer Liste von Firmware-Versionen. |
| 8 | Wähle **deine Firmware** in der Liste | Eine neue Seite mit Knöpfen wie `GoldHEN`, `Linux` oder `Payloads`. |
| 9 | Drücke **GoldHEN** | Der Bildschirm wird kurz schwarz oder bleibt hängen. Das ist normal. |
| 10 | Warte 10 bis 60 Sekunden | Eine Meldung erscheint: `GoldHEN loaded` oder `Payload loaded`. Manchmal passiert nichts sichtbar. |
| 11 | Prüfe das Ergebnis: **Einstellungen** öffnen | Ganz unten steht jetzt **Debug-Einstellungen**. Das ist der Beweis. |

### Kurzfassung

```
Systeminformationen  →  Firmware prüfen
Automatische Downloads  →  aus
Netzwerk  →  DNS 62.210.38.117
Benutzerhandbuch  →  Firmware wählen  →  GoldHEN
Einstellungen  →  Debug-Einstellungen sichtbar?
```

---

## 3. Wenn die DNS nicht funktioniert

Manche Internetanbieter blockieren fremde DNS-Server. Dann ist Schritt 6 rot und die Seite lädt nicht. Öffne in diesem Fall den **Browser** und gehe direkt zu einer dieser Seiten:

- [webkitty.arabpixel.net](http://webkitty.arabpixel.net/) — Firmware 4.50 – 14.02
- [karo218.ir](https://karo218.ir/) — Firmware 5.05 – 14.02

Wähle dort deine Firmware und starte den Exploit. Der Rest ist gleich.

---

## 4. Der Jailbreak ist nicht dauerhaft

Der Jailbreak ist *semi-tethered*:

- Im Ruhemodus bleibt er aktiv.
- Nach dem vollständigen Ausschalten musst du ihn neu starten.
- Ein Neustart dauert nur eine Minute.

---

## 5. Andere Methoden

| Methode | Wann sinnvoll |
| --- | --- |
| BD-J (Blu-ray-Disc) | Wenn der Browser nicht funktioniert. Du brauchst einen Blu-ray-Brenner. |
| PPPwn | Über ein Netzwerkkabel zwischen PS4 und PC. Funktioniert auch, ist aber unzuverlässig. |
| Spielstand-Exploit (Lua) | Über eine bestimmte Spiel-Demo. Umständlich. |

Der Browser ist der einfachste Weg. Nutze die anderen Methoden nur, wenn er bei dir nicht klappt.

---

## 6. Nach dem Jailbreak

- **Offline nutzen:** Öffne die Exploit-Seite einmal mit Internet. Der Cache bleibt gespeichert. Danach funktioniert sie auch ohne Netz.
- **FTP:** GoldHEN hat einen FTP-Server auf Port `2121`. Damit kopierst du Dateien auf die PS4.
- **Payloads:** Lege sie in `/data/payloads/` und starte sie über GoldHEN (`Utilities → PayLoad → LaunchPad`).
- **Linux:** Lade den Linux-Payload mit **1 GB VRAM** für die erste Installation. Siehe [README.md](README.md).

---

## 7. Häufige Probleme

| Problem | Lösung |
| --- | --- |
| Seite lädt nicht | DNS falsch, oder der Anbieter blockiert sie. Nutze die direkte Adresse im Browser. |
| Kernel Panic / Neustart | Normal. Starte den Exploit noch einmal. Mehr als drei Versuche helfen selten. |
| Nach dem Neustart kein GoldHEN | Der Jailbreak ist semi-tethered. Starte den Exploit erneut. |
| Firmware wurde aktualisiert | Jailbreak ist weg. Ein Downgrade ist nur mit einem früheren Backup möglich. |
| Schwarzes Bild bei Linux | Falscher Kernel für dein Modell. Siehe [README.md](README.md). |

---

## Quellen

- [ConsoleMods Wiki — PS4 Standard Jailbreak](https://consolemods.org/wiki/PS4:Standard_Jailbreak)
- [ConsoleMods Wiki — Exploit Chart](https://consolemods.org/wiki/PS4:Exploit_Chart)
- [GoldHEN Releases](https://github.com/GoldHEN/GoldHEN/releases)
