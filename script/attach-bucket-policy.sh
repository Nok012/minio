#!/bin/bash

PERMISSION=$1
BUCKET=$2

if [ -z "$PERMISSION" ] || [ -z "$BUCKET" ]; then
  echo "Usage: ./attach-bucket-policy.sh <permission> <bucket>"
  echo "permission: private, public, download, upload"
  exit 1
fi

docker compose exec mc sh -c "mc anonymous set $PERMISSION \$ALIAS/$BUCKET"