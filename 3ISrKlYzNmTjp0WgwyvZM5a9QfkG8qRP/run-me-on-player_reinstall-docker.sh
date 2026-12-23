#!/bin/bash

echo "==== Preparing /etc/apk/repositories ..."
cp /etc/apk/repositories /etc/apk/repositories_000
cp /etc/apk/repositories.pvbak /etc/apk/repositories
cat /etc/apk/repositories

echo "==== Checking /home/pn/.docker/config.json ..."
ls -l /home/pn/.docker
cat /home/pn/.docker/config.json

echo "==== Preparing /home/playnetwork/.docker ..."
mkdir -p /home/playnetwork/.docker
cp /home/pn/.docker/config.json /home/playnetwork/.docker
ls -l /home/playnetwork/.docker

echo "==== Preparing /root/.docker ..."
mkdir -p /root/.docker
cp /home/pn/.docker/config.json /root/.docker
ls -l /root/.docker

echo "==== Installing packages ..."
apk update
apk add --no-cache wget

echo "==== Removing docker ..."
apk del docker && apk add --no-cache docker && docker run -d -v /var/run/docker.sock:/var/run/docker.sock -v /var/cache/playnetwork/updater:/var/cache/playnetwork/updater -v /var/cache/playnetwork/updaterStaging:/var/cache/playnetwork/updaterStaging -v /home/pn/.docker/config.json:/root/.docker/config.json --name docker-compose docker/compose:1.16.1 -f /var/cache/playnetwork/updater/docker-compose.yml up -d --remove-orphans

echo "==== Running docker ..."
docker run -d -v /var/run/docker.sock:/var/run/docker.sock -v /var/cache/playnetwork/updater:/var/cache/playnetwork/updater -v /var/cache/playnetwork/updaterStaging:/var/cache/playnetwork/updaterStaging -v /home/pn/.docker/config.json:/root/.docker/config.json --name docker-compose docker/compose:1.16.1 -f /var/cache/playnetwork/updater/docker-compose.yml up -d --remove-orphans
