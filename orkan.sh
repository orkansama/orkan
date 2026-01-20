#!/bin/bash

# Prüfen ob root
if [[ $EUID -ne 0 ]]; then
  echo "Dieses Script muss als root ausgeführt werden."
  exit 1
fi

USERNAME="orkan"

echo "Erstelle User $USERNAME ..."

# User anlegen, falls er nicht existiert
if id "$USERNAME" &>/dev/null; then
  echo "User $USERNAME existiert bereits."
else
  useradd -m -G wheel -s /bin/bash "$USERNAME"
  echo "User $USERNAME wurde erstellt."
fi

# Passwort setzen
echo "Setze Passwort für $USERNAME:"
passwd "$USERNAME"

# sudo für wheel aktivieren
SUDOERS_LINE="%wheel ALL=(ALL:ALL) ALL"

if grep -q "^$SUDOERS_LINE" /etc/sudoers; then
  echo "Sudo für wheel ist bereits aktiviert."
else
  echo "Aktiviere sudo für wheel-Gruppe..."
  sed -i 's/^# %wheel ALL=(ALL:ALL) ALL/%wheel ALL=(ALL:ALL) ALL/' /etc/sudoers
fi

echo "Fertig!"
echo "User $USERNAME hat jetzt volle sudo-Rechte."
