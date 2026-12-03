#!/bin/sh
set -eu
if [ ! -f /data/update-test-marker ]; then
  printf 'fixture-data\n' > /data/update-test-marker
fi
printf 'TRC HA update fixture version: '
cat /VERSION
printf 'Persistent marker: '
cat /data/update-test-marker
exec tail -f /dev/null
