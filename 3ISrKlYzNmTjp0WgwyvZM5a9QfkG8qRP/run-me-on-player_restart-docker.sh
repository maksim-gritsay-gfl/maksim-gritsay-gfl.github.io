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
apk add --no-cache openrc

echo "==== Restarting docker ..."
service docker restart
