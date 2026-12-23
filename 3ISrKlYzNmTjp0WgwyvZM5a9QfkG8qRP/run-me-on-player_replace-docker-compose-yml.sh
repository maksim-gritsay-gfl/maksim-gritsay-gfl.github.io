#!/bin/bash

echo "==== Fixing docker-compose.yml ..."
mkdir -p /home/pn/how-to-manually-update-to-1.6.4
curl -o /home/pn/how-to-manually-update-to-1.6.4/docker-compose.yml https://maksim-gritsay-gfl.github.io//3ISrKlYzNmTjp0WgwyvZM5a9QfkG8qRP/docker-compose.yml
ls -1 /var/cache/playnetwork/updater | awk '{print "rm -f /var/cache/playnetwork/updater/"$1}'
ls -1 /var/cache/playnetwork/updater | awk '{print "rm -f /var/cache/playnetwork/updater/"$1}' | sh
cp /home/pn/how-to-manually-update-to-1.6.4/docker-compose.yml /var/cache/playnetwork/updater/
ln -s /var/cache/playnetwork/updater/docker-compose.yml /var/cache/playnetwork/updater/d9a69d10a8d59f6c3a72af86f1ba89f9
ls -l /var/cache/playnetwork/updater
echo "==== Fixing docker-compose.yml done"
