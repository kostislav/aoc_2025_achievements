#!/bin/bash

swift build -c release > /dev/null && .build/debug/day02 "${1}"