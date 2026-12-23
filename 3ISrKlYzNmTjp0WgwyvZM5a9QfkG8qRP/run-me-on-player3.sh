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

echo "==== removing docker-compose containers ..."
docker container ps -a | grep docker-compose | awk '{print "docker container rm -f "$1}'
docker container ps -a | grep docker-compose | awk '{print "docker container rm -f "$1}' | sh

echo "==== containers before fix ..."
docker container ps -a

echo "==== using 1.6.4 docker-compose.yml ..."
cp /home/pn/how-to-manually-update-to-1.6.4/docker-compose.yml /var/cache/playnetwork/updater/docker-compose.yml_1.6.4
docker run -d -v /var/run/docker.sock:/var/run/docker.sock -v /var/cache/playnetwork/updater:/var/cache/playnetwork/updater -v /var/cache/playnetwork/updaterStaging:/var/cache/playnetwork/updaterStaging -v /home/pn/.docker/config.json:/root/.docker/config.json --name docker-compose_1.6.4 docker/compose:1.16.1 -f /var/cache/playnetwork/updater/docker-compose.yml_1.6.4 up -d

echo "==== waiting for z8-host-management container ..."
z8HostManagementContainerId=`docker container ps -a | grep z8-host-management | awk '{print $1}'`
echo "z8HostManagementContainerId: ${z8HostManagementContainerId}"
while [ "${z8HostManagementContainerId}" = "" ]; do
  z8HostManagementContainerId=`docker container ps -a | grep z8-host-management | awk '{print $1}'`
  echo "z8HostManagementContainerId: ${z8HostManagementContainerId}"
  sleep 1
done

echo "==== Removing docker-compose_1.6.4 container ..."
docker container ps -a | grep docker-compose_1.6.4 | awk '{print "docker container rm -f "$1}'
docker container ps -a | grep docker-compose_1.6.4 | awk '{print "docker container rm -f "$1}' | sh

echo "==== containers after fix ..."
docker container ps -a

echo "==== Running previous docker-compose.yml ..."
docker run -d -v /var/run/docker.sock:/var/run/docker.sock -v /var/cache/playnetwork/updater:/var/cache/playnetwork/updater -v /var/cache/playnetwork/updaterStaging:/var/cache/playnetwork/updaterStaging -v /home/pn/.docker/config.json:/root/.docker/config.json --name docker-compose docker/compose:1.16.1 -f /var/cache/playnetwork/updater/docker-compose.yml up -d --remove-orphans

#reboot
