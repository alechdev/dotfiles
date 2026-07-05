#!/bin/bash

if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <workspace 1-10> [focus|move]"
    exit 1
fi

WORKSPACE_TO_FOCUS=$1
ACTION=${2:-focus}

MONITOR_1="DP-1"
MONITOR_2="HDMI-A-1"
WORKSPACES_PER_MONITOR=10

if [ "$WORKSPACE_TO_FOCUS" -lt 1 ] || [ "$WORKSPACE_TO_FOCUS" -gt "$WORKSPACES_PER_MONITOR" ]; then
    echo "Invalid workspace: $WORKSPACE_TO_FOCUS. Must be between 1 and $WORKSPACES_PER_MONITOR."
    exit 1
fi

ACTIVE_MONITOR=$(hyprctl monitors -j | jq -r '.[] | select(.focused == true) | .name')

TARGET_WORKSPACE=$WORKSPACE_TO_FOCUS

if [ "$ACTIVE_MONITOR" = "$MONITOR_1" ]; then
    :
elif [ "$ACTIVE_MONITOR" = "$MONITOR_2" ]; then
    TARGET_WORKSPACE=$((WORKSPACE_TO_FOCUS + WORKSPACES_PER_MONITOR))
else
    echo "Error: Unrecognized active monitor: $ACTIVE_MONITOR"
    exit 1
fi

case "$ACTION" in
focus)
    hyprctl dispatch workspace "$TARGET_WORKSPACE"
    ;;
move)
    hyprctl dispatch movetoworkspacesilent "$TARGET_WORKSPACE"
    ;;
*)
    echo "Invalid action: $ACTION. Valid actions are 'focus' or 'move'."
    exit 1
    ;;
esac
