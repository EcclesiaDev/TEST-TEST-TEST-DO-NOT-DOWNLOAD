#!/bin/sh
# Ecclesia OS - barre des taches style 2012 (Cinnamon)

# Barre en bas, 40 px, toujours visible
gsettings set org.cinnamon panels-enabled "['1:0:bottom']"
gsettings set org.cinnamon panels-height "['1:40']"
gsettings set org.cinnamon panels-autohide "['1:false']"

# Menu a gauche, fenetres au milieu, notifications et horloge a droite,
# bouton "afficher le bureau" tout a droite
gsettings set org.cinnamon enabled-applets "['panel1:left:0:menu@cinnamon.org:0', 'panel1:left:1:grouped-window-list@cinnamon.org:1', 'panel1:right:0:systray@cinnamon.org:2', 'panel1:right:1:xapp-status@cinnamon.org:3', 'panel1:right:2:notifications@cinnamon.org:4', 'panel1:right:3:keyboard@cinnamon.org:5', 'panel1:right:4:network@cinnamon.org:6', 'panel1:right:5:power@cinnamon.org:7', 'panel1:right:6:calendar@cinnamon.org:8', 'panel1:right:7:show-desktop@cinnamon.org:9']"

# Effet verre : seulement si le theme Windows 7 est installe
if [ -d /usr/share/themes/Windows-7 ]; then
  gsettings set org.cinnamon.theme name 'Windows-7'
  gsettings set org.cinnamon.desktop.interface gtk-theme 'Windows-7'
  gsettings set org.cinnamon.desktop.wm.preferences theme 'Windows-7'
fi

# Horloge en 24 h
gsettings set org.cinnamon.desktop.interface clock-use-24h true
