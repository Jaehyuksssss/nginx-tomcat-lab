#!/usr/bin/env bash
set -eu
umask 077
base="${HOME:?}/won-lab"
mkdir -p "$base"/{install,src,mw,app,logs,scripts,backup,temp}
mkdir -p "$base"/mw/{java,nginx,tomcat}
mkdir -p "$base"/mw/tomcat/{engine,instances,scripts}
mkdir -p "$base"/mw/tomcat/instances/was{01,02}
mkdir -p "$base"/app/ffw "$base"/app/bfw/was{01,02}
mkdir -p "$base"/logs/{nginx,was01,was02}
cd "$base"
find . -maxdepth 4 -type d | sort
