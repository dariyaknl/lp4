#!/bin/bash

src="site"
prefix="backup"

if [ ! -d "$src" ]; then
    echo "Error: there is no folder $src"
    exit 1
fi

name="${prefix}_$(date +%F).tar.gz"
tar -czf "$name" "$src"

count=$(ls "$src" | wc -l)
echo "Archive is created: $name, files in the folder: $count"
