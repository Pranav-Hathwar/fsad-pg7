#!/bin/bash
set -e
cd "$(dirname "$0")"

# MongoDB must be running. This drops and recreates the "employees" collection.
mongosh "${MONGO_URL:-mongodb://localhost:27017/fsadlab_db}" --file employees.js
