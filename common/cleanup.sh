#!/bin/bash
set -e
source /build/buildconfig
set -x

apt-get clean
rm -rf /build
rm -rf /tmp/* /var/tmp/*
rm -rf /var/lib/apt/lists/*

# clean up python bytecode
find / -xdev -type f -name '*.pyc' -delete
find / -xdev -type d -name '__pycache__' -empty -delete

rm -f /etc/ssh/ssh_host_*
