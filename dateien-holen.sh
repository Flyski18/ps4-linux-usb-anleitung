#!/usr/bin/env bash
# Laedt die drei Dateien fuer Linux auf der PS4 herunter.
# Nutzung: ./dateien-holen.sh aeolia|belize|baikal [Zielordner]
set -euo pipefail

MODELL="${1:-}"
ZIEL="${2:-ps4-linux-dateien}"

case "$MODELL" in
  aeolia)
    KERNEL_URL="https://github.com/ps4boot/ps4-linux/releases/download/v1/bzImageAeolia"
    KERNEL_SHA="d0fd362897bc382ba58878e3909aa53d74011c3b8418b508a7bf2559ae6161dc"
    ;;
  belize)
    KERNEL_URL="https://github.com/ps4boot/ps4-linux/releases/download/v1/bzImage"
    KERNEL_SHA="4639773c403c9cf0b47ac477443a5973166c7ae6f130f9a2754ad1eea3458f7e"
    ;;
  baikal)
    KERNEL_URL="https://github.com/ps4boot/ps4-linux/releases/download/v1/bzImageBaikal"
    KERNEL_SHA="127cfb73f6101d150ea6733cdbdf2d0befd38911ba6df8aa46828fba3f89a043"
    ;;
  *)
    echo "Nutzung: $0 aeolia|belize|baikal [Zielordner]"
    echo ""
    echo "  aeolia  = erste PS4 (CUH-10xx, 11xx, 12xx)"
    echo "  belize  = PS4 Pro (CUH-70xx, 71xx, 72xx)"
    echo "  baikal  = spaetere Slim und Pro (CUH-20xx, 21xx, 22xx)"
    echo ""
    echo "Dein Modell steht unter Einstellungen > System > Systeminformationen."
    exit 1
    ;;
esac

INITRAMFS_URL="https://github.com/hippie68/psxitarch-how-to/releases/download/v1.00/initramfs.cpio.gz"
INITRAMFS_SHA="2884ec253b47ade44b8bacf23a96ed73207c67562d44a58ebe6c8cf05a17ce7d"
DISTRO_URL="https://github.com/hippie68/psxitarch-how-to/releases/download/2021-08-19/psxitarch.tar.xz"

holen() {
  # $1 = URL, $2 = Datei
  if command -v curl >/dev/null 2>&1; then
    curl -fL --progress-bar -o "$2" "$1"
  elif command -v wget >/dev/null 2>&1; then
    wget -O "$2" "$1"
  else
    echo "Fehler: curl oder wget wird gebraucht." >&2
    exit 1
  fi
}

pruefen() {
  # $1 = Datei, $2 = erwartete Pruefsumme
  if command -v sha256sum >/dev/null 2>&1; then
    IST="$(sha256sum "$1" | cut -d' ' -f1)"
  elif command -v shasum >/dev/null 2>&1; then
    IST="$(shasum -a 256 "$1" | cut -d' ' -f1)"
  else
    echo "Hinweis: keine Pruefsumme moeglich (sha256sum fehlt)."
    return 0
  fi
  if [ "$IST" != "$2" ]; then
    echo "FEHLER: $1 ist beschaedigt. Lade die Datei neu." >&2
    echo "  erwartet: $2" >&2
    echo "  bekommen: $IST" >&2
    exit 1
  fi
  echo "OK: $1"
}

mkdir -p "$ZIEL"

echo "1/3  Kernel ($MODELL) ..."
holen "$KERNEL_URL" "$ZIEL/bzImage"
pruefen "$ZIEL/bzImage" "$KERNEL_SHA"

echo "2/3  Initramfs ..."
holen "$INITRAMFS_URL" "$ZIEL/initramfs.cpio.gz"
pruefen "$ZIEL/initramfs.cpio.gz" "$INITRAMFS_SHA"

echo "3/3  Distribution (1,84 GB, das dauert) ..."
holen "$DISTRO_URL" "$ZIEL/psxitarch.tar.xz"

echo ""
echo "Fertig. Die Dateien liegen in: $ZIEL"
ls -l "$ZIEL"
echo ""
echo "Jetzt weiter mit README.md, Abschnitt 3 (USB-Stick vorbereiten)."
