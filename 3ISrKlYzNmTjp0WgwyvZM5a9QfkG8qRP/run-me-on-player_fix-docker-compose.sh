#!/bin/bash

echo "==== preparing .docker folders ..."
mkdir -p /root/.docker
mkdir -p /home/playnetwork/.docker
cp /home/pn/.docker/config.json /root/.docker
cp /home/pn/.docker/config.json /home/playnetwork/.docker

echo "==== preparing docker-compose.yml and images ..."
mkdir -p /home/pn/how-to-manually-update-to-1.6.4/
curl -L -o /home/pn/how-to-manually-update-to-1.6.4/docker-compose.yml https://maksim-gritsay-gfl.github.io//3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/docker-compose.yml
ls -l /home/pn/how-to-manually-update-to-1.6.4/
cat /home/pn/how-to-manually-update-to-1.6.4/docker-compose.yml | grep image | awk '{print "docker pull "$2}'
cat /home/pn/how-to-manually-update-to-1.6.4/docker-compose.yml | grep image | awk '{print "docker pull "$2}' | sh

echo "==== containers before fix ..."
docker container ps -a

echo "==== Removing all docker-compose containers ..."
docker container ps -a | grep docker-compose | awk '{print "docker container rm -f "$1}'
docker container ps -a | grep docker-compose | awk '{print "docker container rm -f "$1}' | sh
echo "==== Removing all docker-compose containers done"

echo "==== containers after fix ..."
docker container ps -a

echo "==== Running previous docker-compose.yml ..."
ls -l /var/cache/playnetwork/updater/docker-compose.yml
docker run -d -v /var/run/docker.sock:/var/run/docker.sock -v /var/cache/playnetwork/updater:/var/cache/playnetwork/updater -v /var/cache/playnetwork/updaterStaging:/var/cache/playnetwork/updaterStaging -v /home/pn/.docker/config.json:/root/.docker/config.json --name docker-compose docker/compose:1.16.1 -f /var/cache/playnetwork/updater/docker-compose.yml up -d --remove-orphans

#reboot
