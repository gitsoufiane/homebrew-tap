#!/bin/sh
# Checks the Ruby syntax of every formula.
set -eu
for formula in Formula/*.rb; do
  ruby -c "$formula" >/dev/null
done
