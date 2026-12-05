#!/bin/sh
# Start the AnythingLLM server. All data (the SQLite database, documents, vector store, models
# and the .env file the server writes its settings to) lives in STORAGE_DIR, by default
# ${XDG_DATA_HOME}/anything-llm. The server listens on port 3001 (SERVER_PORT), on all interfaces
# unless SERVER_HOST is set. Run anything-llm-collector next to it with the same STORAGE_DIR.
set -e

app=@APPDIR@/server
engines=${app}/node_modules/@prisma/engines

: "${STORAGE_DIR:=${XDG_DATA_HOME:-${HOME}/.local/share}/anything-llm}"
: "${DATABASE_URL:=file:${STORAGE_DIR}/anythingllm.db}"
: "${DISABLE_TELEMETRY:=true}"
NODE_ENV=production
PRISMA_QUERY_ENGINE_LIBRARY=${engines}/libquery_engine-debian-openssl-3.0.x.so.node
PRISMA_SCHEMA_ENGINE_BINARY=${engines}/schema-engine-debian-openssl-3.0.x
PRISMA_ENGINES_CHECKSUM_IGNORE_MISSING=1
PRISMA_HIDE_UPDATE_MESSAGE=1
CHECKPOINT_DISABLE=1
export STORAGE_DIR DATABASE_URL DISABLE_TELEMETRY NODE_ENV PRISMA_QUERY_ENGINE_LIBRARY \
	PRISMA_SCHEMA_ENGINE_BINARY PRISMA_ENGINES_CHECKSUM_IGNORE_MISSING PRISMA_HIDE_UPDATE_MESSAGE \
	CHECKPOINT_DISABLE

if [ ! -d "${STORAGE_DIR}/assets" ]; then
	mkdir -p "${STORAGE_DIR}"
	# The default logos and the empty model and document folders.
	cp -R "${app}/storage/." "${STORAGE_DIR}/"
fi
# dotenv reads .env in the working directory.
cd "${STORAGE_DIR}"

node "${app}/node_modules/prisma/build/index.js" migrate deploy \
	--schema="${app}/prisma/schema.prisma" >/dev/null
exec node "${app}/index.js" "$@"
