# Tugas MikroTik - Alfin Arif Prayoga

Repo buat nyimpen tugas konfigurasi router MikroTik. File utamanya `alfin-config.rsc`, diexport dari RouterOS 7.19.4 di perangkat RB941-2nD (hAP lite).

## Isi konfigurasi

- SSID Wi-Fi: `alfin` (WPA2-PSK)
- IP router / gateway LAN: `192.168.88.1/24`
- DHCP pool: `192.168.88.10` - `192.168.88.254`
- Port LAN: ether2, ether3, ether4, sama wlan1 digabung ke `bridge-lan`
- WAN: ether1 pakai DHCP client
- DNS: `1.1.1.1` sama `8.8.8.8`, router jadi DNS server buat client
- NAT: masquerade keluar ether1
- Limit bandwidth: queue simple `internet-qos` 7M/6M buat subnet `192.168.88.0/24`
- Blokir TikTok: address-list `tiktok` (`tiktok.com`) + firewall filter drop di chain forward

## Catatan

- Default route diarahin manual ke `192.168.50.45`. Hati-hati kalau gateway dari ether1 beda, nanti bentrok sama route dari DHCP client.
- Queue `g` masih kosong, belum ada limitnya.
- Blokir TikTok baru pakai domain `tiktok.com`, jadi kemungkinan belum nutup semua server TikTok.
- Password Wi-Fi di file `.rsc` masih plain text.

## Cara pakai

Import filenya di MikroTik:

```sh
/import file-name=alfin-config.rsc
```

Atau copy manual bagian yang perlu lewat WinBox.
