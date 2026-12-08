#!/usr/bin/env bash
# Do not edit by hand; please use build scripts/templates to make changes
set -eo pipefail

docker context create cimg
docker buildx create --use cimg
docker buildx build --platform=linux/amd64,linux/arm64 --file 8.12/Dockerfile -t cimg/redis:8.12.2 -t cimg/redis:8.12 --push .
docker buildx build --platform=linux/amd64,linux/arm64 --file 8.10/Dockerfile -t cimg/redis:8.10.5 -t cimg/redis:8.10 --push .
docker buildx build --platform=linux/amd64,linux/arm64 --file 8.8/Dockerfile -t cimg/redis:8.8.6 -t cimg/redis:8.8 --push .
docker buildx build --platform=linux/amd64,linux/arm64 --file 8.6/Dockerfile -t cimg/redis:8.6.10 -t cimg/redis:8.6 --push .
docker buildx build --platform=linux/amd64,linux/arm64 --file 8.4/Dockerfile -t cimg/redis:8.4.10 -t cimg/redis:8.4 --push .
docker buildx build --platform=linux/amd64,linux/arm64 --file 8.2/Dockerfile -t cimg/redis:8.2.13 -t cimg/redis:8.2 --push .
docker buildx build --platform=linux/amd64,linux/arm64 --file 8.12/Dockerfile -t cimg/redis:8.12.1 -t cimg/redis:8.12 --push .
docker buildx build --platform=linux/amd64,linux/arm64 --file 8.10/Dockerfile -t cimg/redis:8.10.4 -t cimg/redis:8.10 --push .
docker buildx build --platform=linux/amd64,linux/arm64 --file 8.8/Dockerfile -t cimg/redis:8.8.5 -t cimg/redis:8.8 --push .
docker buildx build --platform=linux/amd64,linux/arm64 --file 8.6/Dockerfile -t cimg/redis:8.6.9 -t cimg/redis:8.6 --push .
