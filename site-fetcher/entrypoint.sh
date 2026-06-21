#!/bin/bash
set -e

echo "Downloading site: $TARGET_URL"
rm -rf /usr/share/nginx/html/*
cd /usr/share/nginx/html

wget -E -k -p "$TARGET_URL" \
  --no-check-certificate \
  --timeout=60 \
  --tries=3 \
  -q

# Move files from the subdirectory up to html root
SUBDIR=$(ls /usr/share/nginx/html | head -1)
mv /usr/share/nginx/html/$SUBDIR/* /usr/share/nginx/html/
mv /usr/share/nginx/html/$SUBDIR/.* /usr/share/nginx/html/ 2>/dev/null || true
rmdir /usr/share/nginx/html/$SUBDIR

echo "Download complete. Starting Nginx..."
exec nginx -g "daemon off;"