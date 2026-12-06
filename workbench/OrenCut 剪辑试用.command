#!/bin/zsh
set -eu
cd -- "${0:A:h}"
node_bin="$HOME/.hermes/tools/node-26.12.1-darwin-arm64/bin/node"
if [[ ! -x "$node_bin" ]]; then
  printf '%s\n' '未找到已验证的本机 Node 26.12.1。' >&2
  exit 1
fi
exec "$node_bin" launch.mjs "$@"
