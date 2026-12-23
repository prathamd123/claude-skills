#!/usr/bin/env bash
# Point mobile app local dev at this Mac's current LAN IP.
set -euo pipefail
APP="${1:-$PWD}"
IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || \
  ifconfig | awk '/inet /&&$2!="127.0.0.1"{print $2; exit}')
[[ "$IP" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "no LAN IP found" >&2; exit 1; }
C="$APP/src/constants/constants.ts"; E="$APP/.env"
grep -q 'const devHost = "' "$C" || { echo "devHost line missing in $C" >&2; exit 1; }
grep -q '^EXPO_PUBLIC_AUCTION_API_URL=' "$E" || { echo "EXPO_PUBLIC_AUCTION_API_URL missing in $E" >&2; exit 1; }
sed -i '' -E "s#const devHost = \"[^\"]*\";#const devHost = \"$IP\";#" "$C"
sed -i '' -E "s#^EXPO_PUBLIC_AUCTION_API_URL=http://[^:/]+:#EXPO_PUBLIC_AUCTION_API_URL=http://$IP:#" "$E"
echo "IP=$IP"
grep -n 'const devHost' "$C"; grep -n '^EXPO_PUBLIC_AUCTION_API_URL' "$E"
