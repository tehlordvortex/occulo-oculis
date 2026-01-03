#!/bin/sh
set -eu

TARGET=${TARGET:-}
if [ "$TARGET" = "" ]; then
  os=$TARGETOS
  arch=$TARGETARCH
  cabi=musl

  if [ "$arch" = "arm" ]; then
    if [ "$TARGETVARIANT" = "v7" ]; then
      cabi=musleabihf
    else
      cabi=musleabi
    fi
  elif [ "$arch" = "arm64" ]; then
    arch=aarch64
  elif [ "$arch" = "amd64" ]; then
    arch=x86_64
  fi

  TARGET="$arch-$os-$cabi"
fi
export TARGET
