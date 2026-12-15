#!/usr/bin/env bash

pIP() {
    ipp=$(curl -s -4 ifconfig.me)
    if [[ -n "$ipp" ]]; then
        echo "$ipp"
    else
        echo "󰟢 null"
    fi
}

lIP() {
    ipl=$(ip address show wlan0 | grep -w inet | awk -F " " '{print $2}' | cut -d '/' -f 1)
    if [[ -n "$ipl" ]]; then
        echo "$ipl"
    else
        echo "󰟢 null"
    fi
}

case $1 in
p)
    pIP
    ;;
l)
    lIP
    ;;
pl)
    publik=$(pIP)
    lokal=$(lIP)
    printf "Ꮮ %sㅤ∣ㅤᏢ %s" "$lokal" "$publik"
    ;;
*)
    ;;
esac
