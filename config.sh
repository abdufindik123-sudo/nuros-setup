#!/bin/bash
set -e

git clone https://github.com/ryohsuke1231/liquid-glass.git /tmp/liquid-glass
mkdir -p /usr/share/gnome-shell/extensions/
cp -r /tmp/liquid-glass/liquid-glass@thinkingcoding1231.gmail.com /usr/share/gnome-shell/extensions/

git clone https://github.com/HIMURAw/gnome-dynamic-island.git /tmp/island
cd /tmp/island
./install.sh

gsettings set org.gnome.shell enabled-extensions "['dynamic-island@himuraw', 'liquid-glass@thinkingcoding1231.gmail.com']"
