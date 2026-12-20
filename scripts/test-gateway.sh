#!/bin/bash

# Pengujian Cloud Gateway
# Cara penggunaan:
#   export GATEWAY_URL="https://domain-azure-milikmu"
#   export BASIC_AUTH="username:password"
#   bash scripts/test-gateway.sh

if [ -z "$GATEWAY_URL" ]; then
    echo "GATEWAY_URL belum diatur!"
    echo "Contoh: export GATEWAY_URL='https://domain-azure-milikmu'"
    exit 1
fi

echo "Target Gateway: $GATEWAY_URL"

echo ""
echo "=== 1. Pengujian HTTPS dan Header ==="
curl -k -sS -D - -o /dev/null "$GATEWAY_URL/" \
    | grep -Ei "HTTP/|X-UAS-Group"
echo ""
echo "=== 2. Pengujian Basic Auth Tanpa Login ==="
curl -k -sS -o /dev/null \
    -w "HTTP Status: %{http_code}\n" \
    "$GATEWAY_URL/admin"

echo ""
echo "=== 3. Pengujian Basic Auth Dengan Login ==="
if [ -z "$BASIC_AUTH" ]; then
    echo "Dilewati. Atur BASIC_AUTH terlebih dahulu."
else
    curl -k -sS -o /dev/null \
        -w "HTTP Status: %{http_code}\n" \
        -u "$BASIC_AUTH" "$GATEWAY_URL/admin"
fi

echo ""
echo "=== 4. Pengujian Rate Limiting ==="
for i in {1..15}; do
    curl -k -sS -o /dev/null \
        -w "Request $i: HTTP %{http_code}\n" \
        "$GATEWAY_URL/"
done

echo ""
echo "Pengujian selesai."
