#!/bin/sh
PORT=${PORT:-8080}
UUID=${UUID:-61e1dd07-1e8d-49da-9de9-40d7cf2eea89}
mkdir -p /etc/xray
cat > /etc/xray/config.json <<EOJSON
{
  "inbounds": [
    {
      "port": $PORT,
      "protocol": "vless",
      "settings": {
        "clients": [{"id": "$UUID"}],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {"path": "/"}
      }
    }
  ],
  "outbounds": [{"protocol": "freedom"}]
}
EOJSON
exec xray run -c /etc/xray/config.json
