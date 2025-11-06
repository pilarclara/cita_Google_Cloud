FROM alpine:latest

RUN apk add --no-cache curl bash

ENV BOT_TOKEN=""
ENV CHAT_ID=""

COPY check.sh /check.sh
RUN chmod +x /check.sh

CMD ["/check.sh"]
