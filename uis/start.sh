#!/bin/sh

cd /app/website
NEXT_PUBLIC_API_URL=${WEBSITE_API_URL} npm run dev -- -H 0.0.0.0 -p 3000 &
WEBSITE_PID=$!

cd /app/backoffice
NEXT_PUBLIC_API_URL=${BACKOFFICE_API_URL} npm run dev -- -H 0.0.0.0 -p 3001 &
BACKOFFICE_PID=$!

wait $WEBSITE_PID
WEBSITE_STATUS=$?

wait $BACKOFFICE_PID
BACKOFFICE_STATUS=$?

if [ $WEBSITE_STATUS -ne 0 ] || [ $BACKOFFICE_STATUS -ne 0 ]; then
  exit 1
fi
