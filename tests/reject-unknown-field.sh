#!/bin/sh

. ./tests/lib/test-setup.sh

foo_setup

echo "whatisthis = I don't even" >> "$conf"

if python3 ./pinch.py pin "$conf";then
  echo "FAIL: Config with unknown field should be rejected"
  exit 1
else
  echo PASS
fi
