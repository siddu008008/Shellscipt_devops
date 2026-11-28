#!/bin/bash

DOMAIN="google.com"

EXPIRY=$(echo | openssl s_client \
-connect "$DOMAIN:443" \
-servername "$DOMAIN" 2>/dev/null |
openssl x509 -noout -enddate |
cut -d= -f2)

if [ -z "$EXPIRY" ]; then
    echo "Unable to retrieve SSL certificate"
    exit 1
fi

EXPIRY_SECONDS=$(date -d "$EXPIRY" +%s)

CURRENT_SECONDS=$(date +%s)

REMAINING=$(( (EXPIRY_SECONDS-CURRENT_SECONDS)/86400 ))

echo "Domain: $DOMAIN"
echo "Certificate Expiry: $EXPIRY"
echo "Remaining Days: $REMAINING"

if [ "$REMAINING" -le 30 ]; then

    echo "WARNING: SSL certificate expires within 30 days!"

else

    echo "SSL certificate is HEALTHY"

fi
