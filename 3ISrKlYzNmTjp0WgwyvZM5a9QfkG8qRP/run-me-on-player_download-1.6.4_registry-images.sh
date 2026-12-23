#!/bin/bash

echo "==== preparing .docker folders ..."
mkdir -p /root/.docker
mkdir -p /home/playnetwork/.docker
cp /home/pn/.docker/config.json /root/.docker
cp /home/pn/.docker/config.json /home/playnetwork/.docker

echo "==== preparing docker-compose.yml and images ..."
mkdir -p /home/pn/how-to-manually-update-to-1.6.4/
curl -L -o /home/pn/how-to-manually-update-to-1.6.4/docker-compose.yml_1.6.4_registry https://maksim-gritsay-gfl.github.io//3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/docker-compose.yml_1.6.4_registry
ls -l /home/pn/how-to-manually-update-to-1.6.4/
cat /home/pn/how-to-manually-update-to-1.6.4/docker-compose.yml_1.6.4_registry | grep image | awk '{print "docker pull "$2}'
cat /home/pn/how-to-manually-update-to-1.6.4/docker-compose.yml_1.6.4_registry | grep image | awk '{print "docker pull "$2}' | sh
