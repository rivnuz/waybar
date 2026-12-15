#!/usr/bin/env bash

if pgrep -x hyprsunset &>/dev/null; then
    pkill -x hyprsunset
else
    hyprsunset -t 5280 -g 88 &
fi
