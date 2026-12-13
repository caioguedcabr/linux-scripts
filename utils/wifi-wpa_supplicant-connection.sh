echo "Connecting to the network..."
sudo wpa_passphrase "NETWORK_NAME" "NETWORK_PASSWORD" > /etc/wpa_supplicant.conf
sudo wpa_supplicant -B -i wlan0 -c /etc/wpa_supplicant.conf

echo "Obtaining IP address..."
sudo dhclient wlan0

echo "Testing connection..."
ping -c 2 google.com

echo "Done! If the ping worked, Wi-Fi is back. Press Enter to close."
read
