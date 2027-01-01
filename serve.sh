#!/bin/sh
set -e

bundle install
npm install
npm run arguments:build
npm run assets:build
npm run social-card:build

JEKYLL_NO_BUNDLER_REQUIRE=true bundle exec jekyll serve --livereload &
JEKYLL_PID=$!

trap 'exit 130' INT
trap 'exit 143' TERM
trap 'kill "$JEKYLL_PID" 2>/dev/null || true' EXIT

while kill -0 "$JEKYLL_PID" 2>/dev/null; do
  if nc -z 127.0.0.1 4000; then
    url=http://127.0.0.1:4000
    open -a "Microsoft Edge" "$url" || open "$url" || echo "Open $url manually"
    break
  fi
  sleep 0.2
done

status=0
wait "$JEKYLL_PID" || status=$?
trap - EXIT
exit "$status"
