#!/usr/bin/env bash

xbps-install openbox

#entropia universe APPID code
APP_ID="3642750"

export XKB_DEFAULT_LAYOUT=se
export __GL_GSYNC_ALLOWED=0
export __GL_VRR_ALLOWED=0
export __GL_YIELD="USLEEP"

echo "startar en isolerad x11-container inuti wayland"

#Bestämmer vilken specifik Wayland-skärm (t.ex. DP-1 eller HDMI-A-1) som ditt fullscreen-fönster ska öppnas på. Du hittar namnen på dina skärmar genom att köra wayland-info i terminalen
#-output HDMI-A-1

#Stänger automatiskt ner Xwayland-servern när den sista X11-klienten (programmet) avslutas.
#-terminate 

#Xwayland :1 -geometry 2560x1440 -fullscreen &

Xwayland :1 -geometry 2560x1440 -fullscreen -output HDMI-A-1 -terminate &

XWAYLAND_PID=$!

sleep 1

DISPLAY=:1 openbox &
OPENBOX_PID=$!

 

DISPLAY=:1 steam "steam://run/$APP_ID" &
STEAM_PID=$!



wait $STEAM_PID


kill $OPENBOX_PID
kill $XWAYLAND_PID

echo "spelet avslutas"
