#!/usr/bin/env bash
# Run my custom ROS 2 Jazzy image with GUI + GPU + persistent workspace

set -e

IMAGE="my-ros2-jazzy:latest"
WORKSPACE="$HOME/wtlin/learn-ros2/ros2_ws"

# Allow local Docker containers to talk to the X server.
if [ -n "$DISPLAY" ]; then
  xhost +local:docker > /dev/null
fi

# Build the image if it doesn't exist yet
if ! docker image inspect "$IMAGE" > /dev/null 2>&1; then
  echo "Image $IMAGE not found, building..."
  "$HOME/wtlin/learn-ros2/docker/build.sh"
fi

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
  "$IMAGE"