#!/usr/bin/env bash

if ! command -v protonvpn >/dev/null 2>&1; then
    exit 1
fi

GetStdout2Place() {
    if [[ "$1" == "server" ]]; then
        echo "$2" | grep -i "$1" | awk '{ print $2"/"$4$5 }'
    else
        echo "$2" | grep -i "$1" | awk '{ print $2 }'
    fi
}

VpnStatus() {
    vpn_status=$(protonvpn status)
    status=$(GetStdout2Place "status" "$vpn_status")
    server=$(GetStdout2Place "server" "$vpn_status")
    load=$(GetStdout2Place "load" "$vpn_status")
    protocol=$(GetStdout2Place "protocol" "$vpn_status")
    if [[ -n "$status" && -n "$server" && -n "$load" && -n "$protocol" ]]; then
        echo "$status | $server | $protocol | $load"
    else
        echo "$status"
    fi
}

VpnPower() {
    vpn_status=$(protonvpn status | grep -Eoi 'connected|disconnected')
    if [[ "$vpn_status" == "Connected" ]]; then
        protonvpn disconnect >/dev/null 2>&1
    else
        protonvpn connect >/dev/null 2>&1
    fi
    pkill -RTMIN+7 waybar && sleep 0.1 && pkill -RTMIN+6 waybar
}

case "$1" in
status)
    VpnStatus
    ;;
power)
    VpnPower
    ;;
*)
    ;;
esac
