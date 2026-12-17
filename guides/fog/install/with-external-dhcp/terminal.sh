ip link
sudo vim /etc/netplan/00-LAN.yaml
sudo netplan try
ip -4 a show dev enp2s0
sudo chmod 600 /etc/netplan/00-LAN.yaml
echo 'Local area network with DHCP for FOG clients'
echo
sudo vim /etc/netplan/01-Internet.yaml
sudo netplan try
sudo ip -4 a show dev wlp3s0
sudo chmod 600 /etc/netplan/01-Internet.yaml
echo 'Internet connection for apt&git'
echo
sudo apt update
sudo apt upgrade
echo
sudo apt install glances
echo 'Server state dashboard for FOG operations, useful'
echo
sudo apt install lynx
lynx wiki.fogproject.org/wiki/index.php
echo 'Oficial FOG Wiki, useful'
echo
sudo apt install dnsmasq-base
dnsmasq -v
echo 'README: Using FOG with no DHCP server: ProxyDHCP with dnsmasq'
echo
sudo git clone --branch stable https://github.com/FOGProject/fogproject.git /opt/fog-src/
echo 'FOGProject source files'
echo
sudo /opt/fog-src/bin/installfog.sh
echo 'FOGProject, no designated DHCP'
echo
sudo mkdir /etc/dnsmasq.d/
sudo vim /etc/dnsmasq.d/fog.conf
dnsmasq --test --conf-file=/etc/dnsmasq.d/fog.conf
sudo chmod 0644 /etc/dnsmasq.d/fog.conf
echo 'Created config for DHCP proxy service; Checked if config syntax is correct'
echo
sudo vim /etc/systemd/system/fog-pxe-proxy.service
sudo systemctl daemon-reload
sudo systemctl enable --now fog-pxe-proxy.service
systemctl status fog-pxe-proxy.service
sudo chmod 0644 /etc/systemd/system/fog-pxe-proxy.service
echo 'Created DHCP proxy service'
echo
curl -s -o /dev/null -w "%{http_code}\n" http://localhost/fog/management/
echo 'Check if web-morda is working'