#!/usr/bin/env bash
# Start (or attach to) the ROS 2 Jazzy dev container. Run on the Ubuntu 20.04 host.
set -euo pipefail
IMAGE=soarm-dev:jazzy
NAME=soarm-dev
WS="$HOME/soarm_ws"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ "${1:-}" = "--rebuild" ] || ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  docker rm -f "$NAME" >/dev/null 2>&1 || true
  docker build -t "$IMAGE" --build-arg USER_UID="$(id -u)" --build-arg USER_GID="$(id -g)" "$HERE"
fi

if [ -z "$(docker ps -q -f name=^${NAME}$)" ]; then
  docker rm -f "$NAME" >/dev/null 2>&1 || true
  xhost +SI:localuser:"$(id -un)" >/dev/null   # allow windows from your own UID only

  GPU_ARGS=()
  # the runtime can be registered on a host without a working NVIDIA driver: check both
  if nvidia-smi >/dev/null 2>&1 && docker info 2>/dev/null | grep -qi 'runtimes:.*nvidia'; then
    GPU_ARGS+=(--gpus all -e NVIDIA_DRIVER_CAPABILITIES=all)
  fi
  if [ -d /dev/dri ]; then
    GPU_ARGS+=(--device /dev/dri --group-add video)
    RENDER_GID="$(getent group render | cut -d: -f3 || true)"
    if [ -n "$RENDER_GID" ]; then GPU_ARGS+=(--group-add "$RENDER_GID"); fi
  fi

  DEV_ARGS=()   # the arm's serial adapter (Lab 11); devices are fixed when the container starts
  for d in /dev/soarm /dev/ttyACM0 /dev/ttyUSB0; do
    if [ -e "$d" ]; then DEV_ARGS+=(--device "$d"); fi
  done

  docker run -d --name "$NAME" --net=host --ipc=host \
    -e DISPLAY="$DISPLAY" -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
    -v "$WS":/home/dev/soarm_ws \
    "${GPU_ARGS[@]}" "${DEV_ARGS[@]}" \
    "$IMAGE" sleep infinity >/dev/null
  echo "started $NAME"
fi

exec docker exec -it "$NAME" bash
