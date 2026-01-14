#!/bin/bash

ACCESS_KEY=$1
SECRET_KEY=$2
POLICY=$3

if [ -z "$ACCESS_KEY" ] || [ -z "$SECRET_KEY" ] || [ -z "$POLICY" ]; then
  echo "Usage: ./create-user.sh <accessKey> <secretKey> <policy>"
  echo "policy: readwrite, readonly, writeonly"
  exit 1
fi

docker compose exec mc sh -c "mc admin user add \$ALIAS $ACCESS_KEY $SECRET_KEY"
docker compose exec mc sh -c "mc admin policy attach \$ALIAS $POLICY --user $ACCESS_KEY"