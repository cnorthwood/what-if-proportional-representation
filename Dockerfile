FROM node:14-alpine3.15 AS builder

RUN apk add python2 py3-requests py3-shapely build-base

WORKDIR /build/
COPY . /build/

RUN ./prepdata.py

RUN yarn install
RUN yarn build

FROM nginx:stable@sha256:3365b0811db5367912f2591c660ec6b4ec3795f3a9e02f675104d1bd25bbb652

# k3s pod network: Traefik's pod IP changes on every restart, so trust the whole range
RUN cat >/etc/nginx/conf.d/real-ip.conf <<'EOF'
set_real_ip_from 10.42.0.0/16;
real_ip_header X-Forwarded-For;
EOF

COPY --from=builder /build/build /usr/share/nginx/html/whatifelection
