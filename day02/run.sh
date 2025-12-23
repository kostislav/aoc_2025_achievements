#!/bin/bash

set -e

if [ $# != 1 ]; then
    echo "Usage: ${0} input_file"
    exit 1
fi

swift build -c release > /dev/null && .build/debug/day02 "${1}"