
#!/bin/bash

CONFIG_FILE="/usr/local/etc/xray/config.json"
PUB_KEY_FILE="/usr/local/etc/xray/public_key.txt"


if [ ! -f "$PUB_KEY_FILE" ]; then
    read -p "Введите ваш Public Key (Reality): " PUB_KEY
    echo "$PUB_KEY" > "$PUB_KEY_FILE"
else
    PUB_KEY=$(cat "$PUB_KEY_FILE")
fi

# Генерация нового UUID
NEW_UUID=$(uuidgen)


IP=$(curl -s ifconfig.me)

# Добавляем нового пользователя в конфиг
jq --arg uuid "$NEW_UUID" '.inbounds[0].settings.clients += [{"id": $uuid, "level": 0}]' "$CONFIG_FILE" > tmp.json && mv tmp.json "$CONFIG_FILE"


systemctl restart xray


VLESS_LINK="vless://$NEW_UUID@$IP:443?encryption=none&type=tcp&security=reality&pbk=$PUB_KEY&sni=www.cloudflare.com&sid=&fp=chrome#New_Reality_User"

echo "Новый VLESS-ключ (TCP + Reality):"
echo $VLESS_LINK
