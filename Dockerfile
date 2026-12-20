FROM alpine:3.20 AS fetcher
ARG EFFECTCRAFT_VERSION=0.26.0

RUN apk add --no-cache curl unzip \
    && curl -fSL "https://github.com/storytold/effectcraft/releases/download/v${EFFECTCRAFT_VERSION}/effectcraft-web-${EFFECTCRAFT_VERSION}.zip" -o /tmp/ec.zip \
    && mkdir -p /site \
    && unzip -q /tmp/ec.zip -d /site \
    && if [ ! -f /site/index.html ]; then \
         SUB=$(dirname "$(find /site -name index.html | head -n 1)"); \
         mv "$SUB"/* /site/; \
       fi \
    && rm -f /tmp/ec.zip

FROM nginx:alpine
ENV PORT=8080
COPY --from=fetcher /site /usr/share/nginx/html
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
EXPOSE 8080
