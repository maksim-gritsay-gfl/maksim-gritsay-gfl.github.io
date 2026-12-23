#!/bin/bash

set -x

echo "==== Checking docker-compose_1.6.4"
docker container ps -a | grep docker-compose_1.6.4
docker container ps -a | grep docker-compose_1.6.4 | awk '{print "docker container exec "$1" pwd"}'
docker container ps -a | grep docker-compose_1.6.4 | awk '{print "docker container exec "$1" pwd"}' | sh

docker container ps -a | grep docker-compose_1.6.4 | awk '{print "docker container rm -f "$1}'
docker container ps -a | grep docker-compose_1.6.4 | awk '{print "docker container rm -f "$1}' | sh
