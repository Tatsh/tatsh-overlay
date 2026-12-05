#!/bin/sh
# Start the AnythingLLM document collector, which parses the files and links the server
# (anything-llm) is given into documents. Run it next to the server with the same STORAGE_DIR
# (by default ${XDG_DATA_HOME}/anything-llm). It listens on 127.0.0.1 (COLLECTOR_HOST), port 8888
# (COLLECTOR_PORT; give the server the same). Links are scraped with a headless Chromium when
# PUPPETEER_EXECUTABLE_PATH points to one; without it the collector only fetches the page. Audio
# and video need ffmpeg in PATH.
set -e

: "${STORAGE_DIR:=${XDG_DATA_HOME:-${HOME}/.local/share}/anything-llm}"
NODE_ENV=production
export STORAGE_DIR NODE_ENV

mkdir -p "${STORAGE_DIR}"
# dotenv reads .env in the working directory.
cd "${STORAGE_DIR}"
exec node @APPDIR@/collector/index.js "$@"
