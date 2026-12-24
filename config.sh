#!/bin/bash
set -e

# Liquid Glass (GNOME 46-51 destekli)
git clone https://github.com/ryohsuke1231/liquid-glass.git /tmp/liquid-glass
mkdir -p /usr/share/gnome-shell/extensions/
cp -r /tmp/liquid-glass/liquid-glass@thinkingcoding1231.gmail.com /usr/share/gnome-shell/extensions/

# Dynamic Island (GNOME 50 gerekli — Fedora 41'de GNOME 47 var, çalışmayabilir)
git clone https://github.com/HIMURAw/gnome-dynamic-island.git /tmp/island
cd /tmp/island
./install.sh || echo "Dynamic Island kurulamadı (GNOME 50 gerekli)"

# Uzantıları etkinleştir
gsettings set org.gnome.shell enabled-extensions "['dynamic-island@himuraw', 'liquid-glass@thinkingcoding1231.gmail.com']" || true

# NurOS kimliği
cat > /etc/os-release <<'E'
PRETTY_NAME="NurOS"
NAME="NurOS"
VERSION_ID="1"
VERSION="1.0"
ID=nuros
ID_LIKE=fedora
HOME_URL="https://github.com/abdufindik123-sudo/nuros-setup"
E

# Plymouth teması (basit)
mkdir -p /usr/share/plymouth/themes/nuros
cat > /usr/share/plymouth/themes/nuros/nuros.plymouth <<'E'
[Plymouth Theme]
Name=NurOS
Description=NurOS
ModuleName=script

[script]
ImageDir=/usr/share/plymouth/themes/nuros
ScriptFile=/usr/share/plymouth/themes/nuros/nuros.script
E

# Waydroid servisi
systemctl enable waydroid-container.service || true
