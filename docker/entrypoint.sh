#!/bin/sh
set -e

echo "strict_chain" > /etc/proxychains/proxychains.conf
echo "proxy_dns" >> /etc/proxychains/proxychains.conf

echo "localnet 127.0.0.0/255.0.0.0" >> /etc/proxychains/proxychains.conf
echo "localnet 192.168.0.0/255.255.0.0" >> /etc/proxychains/proxychains.conf
echo "localnet 172.16.0.0/255.240.0.0" >> /etc/proxychains/proxychains.conf

echo "[ProxyList]" >> /etc/proxychains/proxychains.conf

if [ -n "$PROXY_IP" ] && [ -n "$PROXY_PORT" ]; then
    TYPE=${PROXY_TYPE:-socks5}
    USER=${PROXY_USER:-""}
    PASS=${PROXY_PASS:-""}

    if [ -n "$USER" ] && [ -n "$PASS" ]; then
        echo "$TYPE $PROXY_IP $PROXY_PORT $USER $PASS" >> /etc/proxychains/proxychains.conf
        echo "[Proxychains] 代理已配置: $TYPE $PROXY_IP:$PROXY_PORT (含账号密码认证)"
    else
        echo "$TYPE $PROXY_IP $PROXY_PORT" >> /etc/proxychains/proxychains.conf
        echo "[Proxychains] 代理已配置: $TYPE $PROXY_IP:$PROXY_PORT (无认证)"
    fi

    exec proxychains4 -q /docker-entrypoint.sh "$@"
else
    echo "[Proxychains] 未配置代理环境变量，将尝试直连..."
    exec /docker-entrypoint.sh "$@"
fi
