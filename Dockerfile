FROM nginx:alpine
COPY wise_plugin.tlsn.wasm /usr/share/nginx/html/wise_plugin.tlsn.wasm
RUN printf 'types { application/wasm wasm; }\nserver { listen 8080; root /usr/share/nginx/html; location / { try_files $uri =404; } }\n' > /etc/nginx/conf.d/default.conf
