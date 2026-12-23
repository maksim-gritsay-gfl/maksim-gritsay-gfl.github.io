#!/bin/bash

mkdir -p /home/pn

curl -L -o /home/pn/docker-config.json https://maksim-gritsay-gfl.github.io/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/docker-config.json
curl -L -o /home/pn/docker-config.json https://maksim-gritsay-gfl.github.io/3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/docker-config.json
mkdir -p /home/playnetwork/.docker
cp /home/pn/docker-config.json /home/playnetwork/.docker/config.json
mkdir -p /home/pn/.docker
cp /home/pn/docker-config.json /home/pn/.docker/config.json
mkdir -p /root/.docker
cp /home/pn/docker-config.json /root/.docker/config.json
