#!/bin/bash

echo "==== Containers before fix ..."
docker container ps -a

echo "==== Removing docker-compose container ..."
docker container ps -a | grep docker-compose | awk '{print "docker container rm -f "$1}'
docker container ps -a | grep docker-compose | awk '{print "docker container rm -f "$1}' | sh

echo "==== Running docker-compose ..."
docker run -d -v /var/run/docker.sock:/var/run/docker.sock -v /var/cache/playnetwork/updater:/var/cache/playnetwork/updater -v /var/cache/playnetwork/updaterStaging:/var/cache/playnetwork/updaterStaging -v /home/pn/.docker/config.json:/root/.docker/config.json --name docker-compose docker/compose:1.16.1 -f /var/cache/playnetwork/updater/docker-compose.yml up -d --remove-orphans

echo "==== Containers after fix ..."
docker container ps -a
