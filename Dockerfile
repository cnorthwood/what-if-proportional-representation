FROM node:14-alpine3.15 AS builder

RUN apk add python2 py3-requests py3-shapely build-base

WORKDIR /build/
COPY . /build/

RUN ./prepdata.py

RUN yarn install
RUN yarn build

FROM nginx:stable@sha256:088bc2f2861b61e57216d337d36b6efc308f17946fb3fcbe547e0e809e562e03

# k3s pod network: Traefik's pod IP changes on every restart, so trust the whole range
RUN cat >/etc/nginx/conf.d/real-ip.conf <<'EOF'
set_real_ip_from 10.42.0.0/16;
real_ip_header X-Forwarded-For;
EOF

COPY --from=builder /build/build /usr/share/nginx/html/whatifelection
