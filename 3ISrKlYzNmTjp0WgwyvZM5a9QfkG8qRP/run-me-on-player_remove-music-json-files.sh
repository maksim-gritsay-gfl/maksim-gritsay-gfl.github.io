#!/bin/bash

echo "==== before fix"
ls -l /var/cache/playnetwork/music/ | grep json

echo "==== fixing ..."
rm -fR /var/cache/playnetwork/music/*.json

echo "==== after fix"
ls -l /var/cache/playnetwork/music/ | grep json
