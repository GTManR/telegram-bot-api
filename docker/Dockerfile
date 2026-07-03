# 在 Alpine 内编译 fork，运行层沿用 aiogram 镜像（musl），避免宿主机 glibc 二进制无法执行。
FROM aiogram/telegram-bot-api:latest AS build

USER root
WORKDIR /usr/src/telegram-bot-api

RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.tuna.tsinghua.edu.cn/g' /etc/apk/repositories \
    && apk add --no-cache alpine-sdk linux-headers git zlib-dev openssl-dev gperf cmake

COPY . .

ARG BUILD_JOBS=4
RUN mkdir -p build \
    && cd build \
    && cmake -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX:PATH=.. .. \
    && cmake --build . --target install -j "${BUILD_JOBS}" \
    && strip /usr/src/telegram-bot-api/bin/telegram-bot-api

FROM aiogram/telegram-bot-api:latest

USER root
RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.tuna.tsinghua.edu.cn/g' /etc/apk/repositories \
    && apk add --no-cache proxychains-ng

COPY --from=build /usr/src/telegram-bot-api/bin/telegram-bot-api /usr/local/bin/telegram-bot-api
RUN chmod +x /usr/local/bin/telegram-bot-api

COPY docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
