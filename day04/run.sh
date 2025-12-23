#!/bin/bash

set -e

tmp_dir=$(mktemp -d)
cp "${1}" "${tmp_dir}/input"

docker run --mount "type=bind,src=${tmp_dir},dst=/data" $(docker build -q .) /data/input