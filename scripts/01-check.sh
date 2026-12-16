#!/usr/bin/env bash
set -u
grep '^PRETTY_NAME=' /etc/os-release
uname -m
nproc
free -h
df -h "$HOME"
for cmd in gcc make perl openssl tar curl wget sha256sum java javac nginx ss; do
  command -v "$cmd" || echo "$cmd 미설치 또는 PATH 미등록"
done
if command -v java >/dev/null; then java -version; fi
if command -v javac >/dev/null; then javac -version; fi
printf 'JAVA_HOME=%s\n' "${JAVA_HOME:-미설정}"
dpkg -l | grep -E '^ii +(libpcre|libssl-dev|zlib1g-dev|build-essential)' || true
echo '실습 포트 중 TCP 수신 대기 중인 항목'
if listeners=$(ss -H -lnt); then
  printf '%s\n' "$listeners" | awk '$4 ~ /:(18080|18443|28080|28081)$/ {print $4; found=1} END {if (!found) print "없음"}'
else
  echo '포트 조회 실패' >&2
  exit 1
fi
