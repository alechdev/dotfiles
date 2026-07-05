#!/bin/bash

WG_CONF="$HOME/.wireguard/peer1.conf"
WG_IF="peer1"

if ip link show "$WG_IF" &>/dev/null; then
    sudo wg-quick down "$WG_CONF"
else
    sudo wg-quick up "$WG_CONF"
fi
