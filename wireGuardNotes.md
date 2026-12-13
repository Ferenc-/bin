# Quick setup

## Basic installation
Run the fixed [wg-openwrt-installer.sh](
https://github.com/Ferenc-/Openwrt-Wireguard-Installer/blob/fix-network-filtering/wg-openwrt-installer.sh)
script. Accept defaults but fill out the `Public endpoint (host:port)` correctly.

## Extra changes for WAN access

Edit:

```bash
vi /etc/config/firewall
```

Ensure:

```ini
config zone
  option name 'wg0'
  option input 'ACCEPT'
  option output 'ACCEPT'
  option forward 'DROP'
  list network 'wg0'

# START Needed for WG Client's internet access
# https://forum.openwrt.org/t/solved-wireguard-client-connecting-but-no-access-to-internet-or-the-lan/201113/5
config forwarding
  option src 'wg0'
  option dest 'wan'
# END Needed for WG Client's internet access
```

Apply:

```bash
/etc/init.d/firewall restart
```

## PQC & Wireguard V2 plans

Message from [Jason A. Donenfeld](
https://lists.zx2c4.com/pipermail/wireguard/2026-December/009817.html)
