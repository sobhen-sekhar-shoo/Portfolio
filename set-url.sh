#!/usr/bin/env bash
# Usage: ./set-url.sh https://yourname.github.io/your-repo/
# Replaces the placeholder URL in every file (keep the trailing slash).
set -e
NEW="$1"; [ -z "$NEW" ] && { echo "Usage: ./set-url.sh https://yourname.github.io/your-repo/"; exit 1; }
case "$NEW" in */) ;; *) NEW="$NEW/";; esac
OLD="https://YOUR-USERNAME.github.io/YOUR-REPO/"
grep -rl --exclude=set-url.sh --exclude-dir=.git "$OLD" . | xargs sed -i.bak "s#$OLD#$NEW#g"
find . -name '*.bak' -delete
echo "Updated to $NEW"
