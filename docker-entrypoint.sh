#!/bin/sh
set -e

# Railway provides PORT; default to 8080 for local runs
: "${PORT:=8080}"

# API base URL can come from VITE_API_BASE_URL (Railway Variables) or API_BASE_URL
API_BASE_URL="${VITE_API_BASE_URL:-${API_BASE_URL:-}}"

# Write runtime config for the SPA (served as /config.js)
cat > /usr/share/nginx/html/config.js <<EOF
window.__ORKIO_CONFIG__ = {
  API_BASE_URL: "${API_BASE_URL}"
};
EOF

# Render nginx config with the runtime $PORT
envsubst '\$PORT' < /etc/nginx/conf.d/default.conf > /tmp/default.conf
mv /tmp/default.conf /etc/nginx/conf.d/default.conf

exec nginx -g 'daemon off;'
