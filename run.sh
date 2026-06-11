#!/bin/bash
set -e
cd "$(dirname "$0")"
echo "Installing dependencies..."
npm install
echo "Starting synth server..."
node server.js &
SERVER_PID=$!
sleep 1
open http://localhost:3333
wait $SERVER_PID
