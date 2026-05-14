#!/bin/bash

echo "Pulling Update Images"
docker compose pull

echo "Stop and remove older version"
docker compose down

echo "Start the container"
docker compose up -d
