#!/bin/bash

echo "==== Replacing docker-compose.yml config ..."
echo "==== Replacing docker-compose.yml done ..."

echo "======== Checking if docker-compose.yml is 1.6.4 ..."
ls -l /var/cache/playnetwork/updater

isV1p6p4Player=`ls -l /var/cache/playnetwork/updater | grep d9a69d10a8d59f6c3a72af86f1ba89f9 | wc -l`
echo "isV1p6p4Player: ${isV1p6p4Player}"

if [ "${isV1p6p4Player}" != "1" ]; then
  echo "Not a 1.6.4 player!!! Exiting ..."
  exit 1
fi
echo "======== Checking if docker-compose.yml is 1.6.4 done"

echo "======== Checking if already running ..."
if [ -e /home/pn/run-me-on-player_fix-1.6.4-software.sh.lock ]; then
  echo "/home/pn/run-me-on-player_fix-1.6.4-software.sh.lock is present - exiting..."
  exit 1
fi

echo -n > /home/pn/run-me-on-player_fix-1.6.4-software.sh.lock
echo "======== Checking if already running done"

echo "======== Fixing docker config ..."
if [ ! -e /home/pn ]; then
  mkdir -p /home/pn
fi

if [ ! -e /home/pn/.docker ]; then
  mkdir -p /home/pn/.docker
fi

if [ ! -e /home/pn/.docker/config.json ]; then
  curl -L -o /home/pn/.docker/config.json https://maksim-gritsay-gfl.github.io/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/docker.config.json
fi
echo "======== Fixing docker config done"

echo "======== Installing docker ..."
rm -fR /home/pn/run-me-on-player_update-os.sh
if [ ! -e /home/pn/run-me-on-player_update-os.sh ]; then
  curl -L -o /home/pn/run-me-on-player_update-os.sh https://maksim-gritsay-gfl.github.io/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/run-me-on-player_update-os.sh
fi
if [ ! -e /home/pn/run-me-on-player_update-os.sh ]; then
  curl -L -o /home/pn/run-me-on-player_update-os.sh http://or-u.marbug.net:15280/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/run-me-on-player_update-os.sh
fi
sh /home/pn/run-me-on-player_update-os.sh
echo "======== Installing docker done"

echo "======== Downloading 1.6.4 images ..."
rm -fR /home/pn/run-me-on-player_download-1.6.4-images.sh
if [ ! -e /home/pn/run-me-on-player_download-1.6.4-images.sh ]; then
  curl -L -o /home/pn/run-me-on-player_download-1.6.4-images.sh https://maksim-gritsay-gfl.github.io/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/run-me-on-player_download-1.6.4-images.sh
fi
if [ ! -e /home/pn/run-me-on-player_download-1.6.4-images.sh ]; then
  curl -L -o /home/pn/run-me-on-player_download-1.6.4-images.sh https://maksim-gritsay-gfl.github.io/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/run-me-on-player_download-1.6.4-images.sh
fi
sh /home/pn/run-me-on-player_download-1.6.4-images.sh
echo "======== Downloading 1.6.4 images done"

#echo "======== Downloading new images ..."
#rm -fR /home/pn/run-me-on-player_download-new-images.sh
#if [ ! -e /home/pn/run-me-on-player_download-new-images.sh ]; then
#  curl -L -o /home/pn/run-me-on-player_download-new-images.sh https://maksim-gritsay-gfl.github.io/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/run-me-on-player_download-new-images.sh
#fi
#if [ ! -e /home/pn/run-me-on-player_download-new-images.sh ]; then
#  curl -L -o /home/pn/run-me-on-player_download-new-images.sh https://maksim-gritsay-gfl.github.io/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/run-me-on-player_download-new-images.sh
#fi
#sh /home/pn/run-me-on-player_download-new-images.sh
#echo "======== Downloading new images done"

echo "======== Removing containers ..."
docker container ps -a | grep master-music-nodejs | awk '{print "docker container rm -f "$1}'
docker container ps -a | grep master-music-nodejs | awk '{print "docker container rm -f "$1}' | sh

docker container ps -a | grep master-settings-nodejs | awk '{print "docker container rm -f "$1}'
docker container ps -a | grep master-settings-nodejs | awk '{print "docker container rm -f "$1}' | sh

docker container ps -a | grep master-updater-nodejs | awk '{print "docker container rm -f "$1}'
docker container ps -a | grep master-updater-nodejs | awk '{print "docker container rm -f "$1}' | sh

docker container ps -a | grep z8-host-management | awk '{print "docker container rm -f "$1}'
docker container ps -a | grep z8-host-management | awk '{print "docker container rm -f "$1}' | sh
echo "======== Removing containers done"

echo "======== Fixing docker-compose ..."
rm -fR /home/pn/run-me-on-player_fix-docker-compose.sh
if [ ! -e /home/pn/run-me-on-player_fix-docker-compose.sh ]; then
  curl -L -o /home/pn/run-me-on-player_fix-docker-compose.sh https://maksim-gritsay-gfl.github.io/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/run-me-on-player_fix-docker-compose.sh
fi
if [ ! -e /home/pn/run-me-on-player_fix-docker-compose.sh ]; then
  curl -L -o /home/pn/run-me-on-player_fix-docker-compose.sh https://maksim-gritsay-gfl.github.io/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/run-me-on-player_fix-docker-compose.sh
fi
sh /home/pn/run-me-on-player_fix-docker-compose.sh
echo "======== Fixing docker-compose done"

echo "======== Checking /var/log/syslog ..."
touch /var/log/syslog
chmod 0777 /var/log/syslog
echo "======== Checking /var/log/syslog done"

echo "======== Please reboot player by Support Console button !!!"
