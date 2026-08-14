#!/bin/bash
set -e
IMAGE_NAME=my-project
DOCKER_PLATFORM=linux/amd64
docker build --platform $DOCKER_PLATFORM -f goletalab.Dockerfile -t $IMAGE_NAME .
echo ''
echo '✅ Docker image built successfully!'
echo "  • Interactive shell: docker run -it $IMAGE_NAME:latest"
