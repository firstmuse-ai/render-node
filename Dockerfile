FROM alpine:3.20
RUN apk add --no-cache ca-certificates wget unzip && \
    wget -q https://github.com/XTLS/Xray-core/releases/download/v25.3.6/Xray-linux-64.zip -O /tmp/x.zip && \
    unzip -q /tmp/x.zip -d /usr/local/bin xray && chmod +x /usr/local/bin/xray && rm /tmp/x.zip
COPY config.json /usr/local/etc/xray.json
CMD ["xray","run","-c","/usr/local/etc/xray.json"]
