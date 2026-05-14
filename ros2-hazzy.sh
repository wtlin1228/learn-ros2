#!/usr/bin/env bash
# Run ROS 2 Jazzy desktop-full with GUI + GPU + persistent workspace

# exit on error
set -e

# Allow local Docker containers to talk to the X server.
# Runs every time the script starts; harmless if already set.
if [ -n "$DISPLAY" ]; then
  xhost +local:docker > /dev/null
fi

WORKSPACE="$HOME/wtlin/learn-ros2/ros2_ws"
mkdir -p "$WORKSPACE"

# GPU flag — comment out if you don't have NVIDIA
GPU_FLAG="--gpus all"

docker run -it --rm \
  --name ros2-jazzy \
  --net=host \
  --ipc=host \
  --privileged \
  $GPU_FLAG \
  -e DISPLAY=$DISPLAY \
  -e QT_X11_NO_MITSHM=1 \
  -e XAUTHORITY=$XAUTHORITY \
  -v $XAUTHORITY:$XAUTHORITY \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -v /dev/dri:/dev/dri \
  -v "$WORKSPACE":/root/ros2_ws \
  osrf/ros:jazzy-desktop-full \
  bash