FROM aiogram/telegram-bot-api:latest

RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.tuna.tsinghua.edu.cn/g' /etc/apk/repositories && \
    apk update && \
    apk add --no-cache proxychains-ng

COPY telegram-bot-api.bin /usr/local/bin/telegram-bot-api
RUN chmod +x /usr/local/bin/telegram-bot-api

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
