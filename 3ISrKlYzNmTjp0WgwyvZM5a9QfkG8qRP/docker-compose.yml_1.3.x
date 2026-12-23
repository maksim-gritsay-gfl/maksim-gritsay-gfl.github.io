  version: '3'
  services:
    diagnostic_app:
      environment:
        - DIAGNOSTIC_LOGGING_LEVEL=info
        - DIAGNOSTIC_NETWORK_INTERFACE=enp1s0
        - DIAGNOSTIC_NETWORK_VERBOSE=false
      volumes:
        - /etc/localtime:/etc/localtime:ro
        - /home/playnetwork/.playnetwork/dns.conf:/etc/resolv.conf:ro
        - /home/playnetwork/.playnetwork:/home/playnetwork/.playnetwork
        - /tmp/playnetwork:/tmp/playnetwork
        - /var/lib/dpkg/status:/var/lib/dpkg/status
      container_name: diagnostic-nodejs
      logging:
        driver: "journald"
      restart: always
      network_mode: "host"
      image: playnetwork/master-diagnostic-nodejs:1.2.12
      entrypoint: node dist
    music_app:
      environment:
        - MUSIC_CACHE_PLAYBACK_NETWORK_INTERFACE=enp1s0
        - MUSIC_CACHE_PLAYBACK_VERBOSE=false
        - MUSIC_CACHE_TEMP=/var/cache/playnetwork/staging
        - MUSIC_CACHE_TEMP_STREAMING=/var/cache/playnetwork/stagingStreaming
        - MUSIC_LOGGING_LEVEL=debug
        - UV_THREADPOOL_SIZE=16
      volumes:
        - /etc/localtime:/etc/localtime:ro
        - /home/playnetwork/.playnetwork/dns.conf:/etc/resolv.conf:ro
        - /home/playnetwork/.playnetwork:/home/playnetwork/.playnetwork
        - /home/playnetwork/.playnetwork/credentials.json:/home/playnetwork/.playnetwork/credentials.json
        - /tmp/playnetwork:/tmp/playnetwork
        - /var/cache/playnetwork:/var/cache/playnetwork
      devices:
        - "/dev/snd"
      container_name: music-nodejs
      logging:
        driver: "journald"
      restart: always
      network_mode: "host"
      image: playnetwork/master-music-nodejs:1.3.24
      entrypoint: node dist
    realtime_app:
      environment:
        - REALTIME_NETWORK_NETWORK_INTERFACE=enp1s0
        - REALTIME_NETWORK_VERBOSE=false
        - REALTIME_LOGGING_LEVEL=debug
      volumes:
        - /etc/apt:/etc/apt
        - /etc/localtime:/etc/localtime:ro
        - /home/playnetwork/.playnetwork/dns.conf:/etc/resolv.conf:ro
        - /home/playnetwork/.playnetwork/credentials.json:/home/playnetwork/.playnetwork/credentials.json
        - /tmp/playnetwork:/tmp/playnetwork
        - /var/log/:/var/log/
        - /var/run/docker.sock:/var/run/docker.sock
        - /var/cache/playnetwork:/var/cache/playnetwork
      container_name: realtime-nodejs
      logging:
        driver: "journald"
      restart: always
      network_mode: "host"
      image: playnetwork/master-realtime-nodejs:1.1.3
      entrypoint: node dist
    settings_app:
      environment:
        - SETTINGS_HARDWARE_INTERFACE=enp1s0
        - SETTINGS_HARDWARE_VERBOSE=false
        - SETTINGS_LOGGING_LEVEL=debug
        - SETTINGS_NETWORK_DNS_HOST=/home/playnetwork/.playnetwork/dns/resolv.conf
        - SETTINGS_NETWORK_DNS_CONTAINER=/home/playnetwork/.playnetwork/dns.conf
      volumes:
        - /home/playnetwork/.playnetwork/dns.conf:/etc/resolv.conf:ro
        - /home/playnetwork/time/:/home/playnetwork/time/
        - /home/playnetwork/time/host/:/home/playnetwork/time/host/
        - /home/playnetwork/time/container/:/home/playnetwork/time/container/
        - /etc/localtime:/etc/localtime:ro
        - /usr/share/zoneinfo/:/home/playnetwork/time/zoneinfo/
        - /home/playnetwork/.playnetwork:/home/playnetwork/.playnetwork
        - /run/resolvconf/:/home/playnetwork/.playnetwork/dns/
        - /tmp/playnetwork:/tmp/playnetwork
        - /var/cache/playnetwork:/var/cache/playnetwork
      container_name: settings-nodejs
      logging:
        driver: "journald"
      restart: always
      network_mode: "host"
      privileged: true
      image: playnetwork/master-settings-nodejs:1.1.14
      entrypoint: node dist
    updater_app:
      environment:
        - UPDATER_CACHE_TEMP=/var/cache/playnetwork/updaterStaging
        - UPDATER_INTERVAL_MINUTES=15
        - UPDATER_LOGGING_LEVEL=debug
        - UPDATER_DOCKER_YML_PATH=/var/cache/playnetwork/updater
      volumes:
        - /etc/localtime:/etc/localtime:ro
        - /home/playnetwork/.playnetwork/dns.conf:/etc/resolv.conf:ro
        - /home/playnetwork/.playnetwork:/home/playnetwork/.playnetwork
        - /tmp/playnetwork:/tmp/playnetwork
        - /var/cache/playnetwork:/var/cache/playnetwork
        - /var/run/docker.sock:/var/run/docker.sock
      container_name: updater-nodejs
      logging:
        driver: "journald"
      restart: always
      network_mode: "host"
      image: playnetwork/master-updater-nodejs:1.0.9
      entrypoint: node dist
