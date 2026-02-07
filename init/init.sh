
#!/bin/bash
# https://raw.githubusercontent.com/vrtmrz/obsidian-livesync/main/utils/couchdb/couchdb-init.sh

if [[ -z "$COUCHDB_HOST" ]]; then
    echo "ERROR: COUCHDB_HOST missing"
    exit 1
fi
if [[ -z "$COUCHDB_PORT" ]]; then
    echo "ERROR: COUCHDB_PORT missing"
    exit 1
fi
if [[ -z "$COUCHDB_USERNAME" ]]; then
    echo "ERROR: COUCHDB_USERNAME missing"
    exit 1
fi
if [[ -z "$COUCHDB_PASSWORD" ]]; then
    echo "ERROR: COUCHDB_PASSWORD missing"
    exit 1
fi
if [[ -z "$COUCHDB_NODE" ]]; then
    echo "INFO: defaulting to _local"
    COUCHDB_NODE=_local
fi
if [[ -z "$COUCHDB_DATABASE" ]]; then
    echo "ERROR: COUCHDB_DATABASE missing"
    exit 1
fi

COUCHDB_URL="http://${COUCHDB_HOST}:${COUCHDB_PORT}"

echo "-- Configuring CouchDB by REST APIs... -->"

until (curl -X POST "${COUCHDB_URL}/_cluster_setup" -H "Content-Type: application/json" -d "{\"action\":\"enable_single_node\",\"COUCHDB_USERNAME\":\"${COUCHDB_USERNAME}\",\"COUCHDB_PASSWORD\":\"${COUCHDB_PASSWORD}\",\"bind_address\":\"0.0.0.0\",\"port\":5984,\"singlenode\":true}" --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done
until (curl -X PUT "${COUCHDB_URL}/_node/${COUCHDB_NODE}/_config/chttpd/require_valid_user" -H "Content-Type: application/json" -d '"true"' --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done
until (curl -X PUT "${COUCHDB_URL}/_node/${COUCHDB_NODE}/_config/chttpd_auth/require_valid_user" -H "Content-Type: application/json" -d '"true"' --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done
until (curl -X PUT "${COUCHDB_URL}/_node/${COUCHDB_NODE}/_config/httpd/WWW-Authenticate" -H "Content-Type: application/json" -d '"Basic realm=\"couchdb\""' --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done
until (curl -X PUT "${COUCHDB_URL}/_node/${COUCHDB_NODE}/_config/httpd/enable_cors" -H "Content-Type: application/json" -d '"true"' --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done
until (curl -X PUT "${COUCHDB_URL}/_node/${COUCHDB_NODE}/_config/chttpd/enable_cors" -H "Content-Type: application/json" -d '"true"' --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done
until (curl -X PUT "${COUCHDB_URL}/_node/${COUCHDB_NODE}/_config/chttpd/max_http_request_size" -H "Content-Type: application/json" -d '"4294967296"' --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done
until (curl -X PUT "${COUCHDB_URL}/_node/${COUCHDB_NODE}/_config/couchdb/max_document_size" -H "Content-Type: application/json" -d '"50000000"' --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done
until (curl -X PUT "${COUCHDB_URL}/_node/${COUCHDB_NODE}/_config/cors/credentials" -H "Content-Type: application/json" -d '"true"' --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done
until (curl -X PUT "${COUCHDB_URL}/_node/${COUCHDB_NODE}/_config/cors/origins" -H "Content-Type: application/json" -d '"capacitor://localhost,http://localhost"' --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done
until (curl -X PUT "${COUCHDB_URL}/${COUCHDB_DATABASE}" --user "${COUCHDB_USERNAME}:${COUCHDB_PASSWORD}"); do sleep 5; done

echo "<-- Configuring CouchDB by REST APIs Done!"
