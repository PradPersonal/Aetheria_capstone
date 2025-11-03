#!/bin/sh

# Replace environment variables in the env.js file
envsubst < /usr/share/nginx/html/env.template.js > /usr/share/nginx/html/env.js

# Execute the CMD from the Dockerfile
exec "$@"