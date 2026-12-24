# 2025-07-27 13:31:45 by RouterOS 7.19.4
# software id = 769Z-6VGC
#
# model = RB941-2nD
# serial number = HF00945ZZJ4
/interface bridge
add comment=LAN-BRIDGE name=bridge-lan protocol-mode=none
/interface wireless
set [ find default-name=wlan1 ] band=2ghz-b/g/n disabled=no mode=ap-bridge \
    ssid=alfin
/interface wireless security-profiles
set [ find default=yes ] authentication-types=wpa2-psk mode=dynamic-keys \
    supplicant-identity=MikroTik wpa2-pre-shared-key=alfin12345
/ip pool
add name=dhcp-pool ranges=192.168.88.10-192.168.88.254
/ip dhcp-server
add address-pool=dhcp-pool interface=bridge-lan name=dhcp-lan
/queue simple
add name=g target=""
add max-limit=7M/6M name=internet-qos target=192.168.88.0/24
/interface bridge port
add bridge=bridge-lan comment=LAN interface=ether2
add bridge=bridge-lan comment=LAN interface=ether3
add bridge=bridge-lan comment=LAN interface=ether4
add bridge=bridge-lan comment=LAN interface=wlan1
/ip address
add address=192.168.88.1/24 comment=LAN-GW interface=bridge-lan network=\
    192.168.88.0
/ip dhcp-client
add comment=WAN-DHCP interface=ether1
/ip dhcp-server network
add address=192.168.88.0/24 dns-server=192.168.88.1 gateway=192.168.88.1
/ip dns
set allow-remote-requests=yes servers=1.1.1.1,8.8.8.8
/ip firewall address-list
add address=tiktok.com list=tiktok
/ip firewall filter
add action=drop chain=forward comment=Block-TikTok dst-address-list=tiktok \
    src-address=192.168.88.0/24
/ip firewall nat
add action=masquerade chain=srcnat comment=NAT-WAN out-interface=ether1
/ip route
add disabled=no dst-address=0.0.0.0/0 gateway=192.168.50.45 routing-table=\
    main suppress-hw-offload=no
/system identity
set name=alfin
