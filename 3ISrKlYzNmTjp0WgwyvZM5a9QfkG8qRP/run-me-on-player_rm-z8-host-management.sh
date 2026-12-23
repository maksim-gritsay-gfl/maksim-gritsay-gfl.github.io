#!/bin/bash

echo "==== Before fix ..."
docker container ps -a

echo "==== Removing z8-host-management container ..."
docker container ps -a | grep z8-host-management | awk '{print "docker container rm -f "$1}'
docker container ps -a | grep z8-host-management | awk '{print "docker container rm -f "$1}' | sh

echo "==== After fix ..."
docker container ps -a
