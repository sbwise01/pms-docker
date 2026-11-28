# syntax=docker/dockerfile:1

# Upstream Plex base — bump on Plex releases (wrapper semver lives in VERSION).
# Rebuild wrapper only (no FROM change) so CI can cut 2.3.1 after burned 2.3.0.
FROM --platform=linux/amd64 index.docker.io/plexinc/pms-docker:1.43.5.11079-b3b13e506

RUN apt update && apt install -y rsync postgresql-client python3 vim

COPY VERSION /etc/pms-docker/VERSION
COPY hashMovies.py /usr/bin
RUN chmod 755 /usr/bin/hashMovies.py
