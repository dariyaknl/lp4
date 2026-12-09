#!/bin/bash

port=8080
pages="index.html about.html missing.html"

for page in $pages; do
    code=$(curl -s -o /dev/null -w "%{http_code}" \
    "http://localhost:$sport/$page")

if [ "$code" -eq 200 ]; then
  echo "$page: $code - is working"
else
  echo "$page: $code - error"
fi
done
