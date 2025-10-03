#!/bin/bash

ACTION="$1"
logger "Lid handler called with action: $ACTION"

case "$ACTION" in
    "close")
        # 合盖 - 关闭背光
        echo 0 > /sys/class/backlight/*/brightness 2>/dev/null
        BRIGHTNESS=$(cat /sys/class/backlight/*/brightness 2>/dev/null || echo "unknown")
        logger "Lid CLOSED: Screen turned OFF (brightness: $BRIGHTNESS)"
        ;;
    "open")
        # 开盖 - 开启背光
        echo 15 > /sys/class/backlight/*/brightness 2>/dev/null
        BRIGHTNESS=$(cat /sys/class/backlight/*/brightness 2>/dev/null || echo "unknown")
        logger "Lid OPENED: Screen turned ON (brightness: $BRIGHTNESS)"
        ;;
    *)
        # 默认行为：根据当前状态自动判断
        LID_STATE=$(cat /proc/acpi/button/lid/LID/state 2>/dev/null | awk '{print $2}')
        logger "Lid auto-detection: state=$LID_STATE"
        
        if [ "$LID_STATE" = "closed" ]; then
            echo 0 > /sys/class/backlight/*/brightness 2>/dev/null
        else
            echo 15 > /sys/class/backlight/*/brightness 2>/dev/null
        fi
        ;;
esac
