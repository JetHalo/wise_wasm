FROM nginx:alpine
COPY wise_plugin.tlsn.wasm /usr/share/nginx/html/wise_plugin.tlsn.wasm
COPY default.conf.template /etc/nginx/templates/default.conf.template
