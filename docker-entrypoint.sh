#!/bin/bash
set -e

echo "Start prod"
npm run start:prod

exec "$@"