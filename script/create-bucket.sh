#!/bin/bash

BUCKET=$1

if [ -z "$BUCKET" ]; then
  echo "Usage: ./create-bucket.sh <bucket-name>"
  exit 1
fi

docker compose exec mc sh -c "mc mb \$ALIAS/$BUCKET" 