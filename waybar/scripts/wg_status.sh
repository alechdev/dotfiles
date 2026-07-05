#!/bin/bash

WG_CONF="$HOME/.wireguard/peer1.conf"
WG_IF="peer1"

if ip link show "$WG_IF" &>/dev/null; then
    echo '{"text":"WG UP","class":"connected","tooltip":"WireGuard connected"}'
else
    echo '{"text":"WG DOWN","class":"disconnected","tooltip":"WireGuard disconnected"}'
fi
