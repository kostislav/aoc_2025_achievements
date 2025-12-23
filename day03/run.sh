#!/bin/bash

set -e

if [ $# != 1 ]; then
    echo "Usage: ${0} input_file"
    exit 1
fi

tmp_dir=$(mktemp -d)
cp "${1}" "${tmp_dir}/input"

docker run --platform linux/amd64 --mount "type=bind,src=${tmp_dir},dst=/data" $(docker build --platform linux/amd64 -q .) /data/input