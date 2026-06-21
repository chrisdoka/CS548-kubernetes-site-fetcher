FROM nginx:1.29.5-alpine

# Install wget and bash
RUN apk add --no-cache wget bash

# Copy startup script
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# TARGET_URL is the site to download — set at runtime
ENV TARGET_URL="https://www.csd.uoc.gr/"

EXPOSE 80

ENTRYPOINT ["/entrypoint.sh"]