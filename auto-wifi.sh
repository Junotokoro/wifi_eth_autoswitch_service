#!/bin/bash
# Auto Wi-Fi toggle based on Ethernet link state
# Logs only when state actually changes

ETH_IF="eth0"
WLAN_IF="wlan0"
STATE_FILE="/run/auto-wifi.state"
LOG_TAG="auto-wifi"

# Проверяем, есть ли Ethernet-соединение
if /sbin/ethtool $ETH_IF 2>/dev/null | grep -q "Link detected: yes"; then
    CURRENT_STATE="eth_on"
else
    CURRENT_STATE="eth_off"
fi

# Читаем предыдущее состояние, если файл существует
if [ -f "$STATE_FILE" ]; then
    PREV_STATE=$(cat "$STATE_FILE")
else
    PREV_STATE="unknown"
fi

# Если состояние изменилось — действуем
if [ "$CURRENT_STATE" != "$PREV_STATE" ]; then
    echo "$CURRENT_STATE" > "$STATE_FILE"
    
    if [ "$CURRENT_STATE" = "eth_on" ]; then
        #/sbin/ip link set $WLAN_IF down
		rfkill block wifi
        logger -t $LOG_TAG "Ethernet connected → Wi-Fi disabled"
    else
        #/sbin/ip link set $WLAN_IF up
		rfkill unblock wifi
        logger -t $LOG_TAG "Ethernet disconnected → Wi-Fi enabled"
    fi
fi
