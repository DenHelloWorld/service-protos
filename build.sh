#!/bin/bash
set -e

PLUGIN="$(npm root)/.bin/protoc-gen-ts_proto.cmd"

protoc \
  --plugin="$PLUGIN" \
  --ts_proto_out=dist \
  --ts_proto_opt=outputServices=grpc-js \
  --ts_proto_opt=esModuleInterop=true \
  -I=src/ \
  src/proto/users/user.proto