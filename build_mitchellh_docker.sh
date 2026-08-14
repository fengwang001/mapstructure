#!/bin/bash
set -e
IMAGE_NAME=${1:-my-project}
DOCKER_PLATFORM=${2:-linux/amd64}
docker build --platform $DOCKER_PLATFORM -f mitchellh.Dockerfile -t $IMAGE_NAME .
echo "✅ Docker image built: $IMAGE_NAME"
