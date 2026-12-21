# The yopass server for Lambda with DynamoDB, from cruxstack/yopass-serverless releases.

FROM alpine:3 AS package

# `download/v<version>` or `latest/download`
ARG YOPASS_SERVER_RELEASE_PATH
ARG YOPASS_SERVER_ARCH=arm64

ADD https://github.com/cruxstack/yopass-serverless/releases/${YOPASS_SERVER_RELEASE_PATH}/checksums.txt /tmp/checksums.txt
ADD https://github.com/cruxstack/yopass-serverless/releases/${YOPASS_SERVER_RELEASE_PATH}/yopass-serverless_lambda_${YOPASS_SERVER_ARCH}.zip /tmp/package.zip

RUN cd /tmp \
    && grep " yopass-serverless_lambda_${YOPASS_SERVER_ARCH}.zip$" checksums.txt \
    | sed "s/ .*/  package.zip/" | sha256sum -c -
