#!/bin/sh

client_log=unit-test-client.log
server_log=unit-test-server.log

rm -f $client_log $server_log

cleanup()
{
    kill "$server_pid" 2>/dev/null || :
    wait "$server_pid" 2>/dev/null || :
}

echo "Starting server"
./unit-test-server > $server_log 2>&1 &
server_pid=$!
trap cleanup EXIT
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM

sleep 1

echo "Starting client"
./unit-test-client > $client_log 2>&1
