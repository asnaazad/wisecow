#!/bin/bash

url=$1

if [ -n "$2" ]; then
    status=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 --cacert "$2" "$url")
else
    status=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$url")
fi

result=$?

echo "Checking: $url"
echo "HTTP Status Code: $status"

if [ "$result" -eq 0 ] && [[ "$status" == 2?? ]]; then
    echo "Application is UP"
else
    echo "Application is DOWN"
    exit 1
fi