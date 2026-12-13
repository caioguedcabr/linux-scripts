#!/bin/bash
echo "=== Linux Wi-Fi Fixer ==="

echo "1. Terminating old network connections (if any)..."
sudo pkill wpa_supplicant
sudo pkill dhclient

echo "2. Applying anti-bug configuration to NetworkManager..."
sudo sh -c 'printf "[device]\nwifi.scan-rand-mac-address=no\n" > /etc/NetworkManager/conf.d/99-unblock-wifi.conf'

echo "3. Unblocking Wi-Fi..."
sudo rfkill unblock all

echo "4. Restarting NetworkManager (this may take a few minutes...)"
sudo systemctl restart NetworkManager

echo "5. Bringing up the Wi-Fi interface..."
sudo ip link set wlan0 up

echo "6. Waiting for the board to wake up..." 
sleep 5
 
echo "=== Done! ==="
