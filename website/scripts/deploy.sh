#!/bin/sh
# Builds the site and uploads it to LebensWert Hosting
# (https://hosting.lebenswert.earth). Site and folder come from
# website/lebenswert.json.
#
#   LW_DEPLOY_TOKEN=lwd_… website/scripts/deploy.sh                # test address
#   LW_DEPLOY_TOKEN=lwd_… website/scripts/deploy.sh --live         # then go live
#   … --message "v1.1.1 downloads"                                 # note in the history
#
# Extra arguments go to lebenswert-deploy unchanged. The token is only read
# from the environment (never as an argument); if it is not set there, it is
# taken from website/.env (git-ignored), e.g. `LW_DEPLOY_TOKEN=lwd_…`.
# Needs Hugo and Node >= 20.
set -eu

cd "$(dirname "$0")/.."

if [ -z "${LW_DEPLOY_TOKEN:-}" ] && [ -f .env ]; then
  set -a
  . ./.env
  set +a
fi

if [ -z "${LW_DEPLOY_TOKEN:-}" ]; then
  echo "LW_DEPLOY_TOKEN is not set (environment or website/.env)" >&2
  exit 2
fi

# A clean build: no stale files from earlier builds in the upload.
rm -rf public
hugo --minify
python3 scripts/check-links.py public

npx --yes "${LW_DEPLOY_PACKAGE:-https://hosting.lebenswert.earth/downloads/lebenswert-deploy.tgz}" "$@"
