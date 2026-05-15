#!/usr/bin/env bash
# Build the custom ROS 2 Jazzy image

set -e

cd "$(dirname "$0")"
docker build -t my-ros2-jazzy:latest .

echo ""
echo "✓ Built my-ros2-jazzy:latest"