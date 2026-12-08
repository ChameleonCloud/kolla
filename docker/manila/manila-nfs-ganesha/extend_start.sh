#!/bin/bash

# ref: https://github.com/nfs-ganesha/nfs-ganesha/issues/114
function init_rpc {
  rpcbind || return 0
  rpc.statd -L || return 0
  rpc.idmapd || return 0
  sleep 1
}

init_rpc

# /run is the host's /run (bind mount), which is emptied on reboot.
# ganesha exits if it can't write /var/run/ganesha/ganesha.pid.
mkdir -p /run/ganesha

mkdir -p /etc/ganesha/export.d
# ganesha.conf includes this file; Ganesha won't start if it's missing.
touch /etc/ganesha/export.d/INDEX.conf
