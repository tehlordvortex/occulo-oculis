ARG ZIG_IMAGE=docker.io/vrtxdotsh/zig:master
FROM --platform=${BUILDPLATFORM} ${ZIG_IMAGE} AS zig

FROM scratch AS tessdata
ARG ENG_TESSDATA_URL=https://github.com/tesseract-ocr/tessdata/raw/ced78752cc61322fb554c280d13360b35b8684e4/eng.traineddata
ADD ${ENG_TESSDATA_URL} /

FROM --platform=${BUILDPLATFORM} alpine:edge AS builder

RUN apk add --no-cache cmake ninja python3 nasm make libtool automake autoconf
COPY --from=zig / /usr

ENV ZIG=zig
ENV ZIG_LOCAL_CACHE_DIR=/cache/zig-local
ENV ZIG_GLOBAL_CACHE_DIR=/cache/zig-global

ARG WIPE_ZIG_CACHE=""
RUN --mount=type=cache,target=${ZIG_LOCAL_CACHE_DIR} \
  --mount=type=cache,target=${ZIG_GLOBAL_CACHE_DIR} \
  if [ "${WIPE_ZIG_CACHE}" != "" ]; then \
  rm -rf ${ZIG_LOCAL_CACHE_DIR}/* ${ZIG_GLOBAL_CACHE_DIR}/*; \ 
  fi

WORKDIR /build
ADD build.zig /build/
ADD build.zig.zon /build/
RUN --mount=type=cache,target=${ZIG_LOCAL_CACHE_DIR} \
  --mount=type=cache,target=${ZIG_GLOBAL_CACHE_DIR} \
  ${ZIG} build --fetch=all

ADD . /build/

ARG TARGETOS
ARG TARGETARCH
ARG TARGETVARIANT
ARG ZIG_BUILD_FLAGS="-Doptimize=Debug"
ARG EXE
ENV CMAKE_GENERATOR=Ninja
ENV ASM_NASM=/usr/bin/nasm
RUN --mount=type=cache,target=${ZIG_LOCAL_CACHE_DIR} \
  --mount=type=cache,target=${ZIG_GLOBAL_CACHE_DIR} \
  . /build/docker/target.sh && exec sh -c "${ZIG} build ${EXE} -Dtarget=\${TARGET} ${ZIG_BUILD_FLAGS}"

FROM alpine:edge AS tests

WORKDIR /app
COPY --from=builder /build/zig-out/bin/test:* /app/
COPY --from=builder /build/zig-out/share/alsa /app/share/alsa
COPY docker/test.sh /app/test.sh

ENV ALSA_CONFIG_DIR=/app/share/alsa
VOLUME [ "/app/data" ]
WORKDIR /app/data
ENTRYPOINT [ "/app/test.sh", "/app" ]

FROM scratch AS frame_exporter

WORKDIR /app
COPY --from=builder /build/zig-out/bin/frame_exporter /app/frame_exporter
COPY --from=builder /build/zig-out/share/alsa /app/share/alsa

ENV ALSA_CONFIG_DIR=/app/share/alsa
VOLUME [ "/app/data" ]
WORKDIR /app/data
ENTRYPOINT [ "/app/frame_exporter" ]

FROM scratch AS frame_reader

WORKDIR /app
COPY --from=tessdata / /app/tessdata
COPY --from=builder /build/zig-out/bin/frame_reader /app/frame_reader

VOLUME [ "/app/data" ]
WORKDIR /app/data
ENV TESSDATA_PREFIX=/app/tessdata
ENTRYPOINT [ "/app/frame_reader" ]
