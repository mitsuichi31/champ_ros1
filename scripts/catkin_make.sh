#!/usr/bin/env bash
set -euo pipefail

host_uid="$(id -u)"
host_gid="$(id -g)"

docker compose run --rm \
  -e HOST_UID="${host_uid}" \
  -e HOST_GID="${host_gid}" \
  champ bash -lc '
  set -euo pipefail
  cd /root/champ_ws
  if [ ! -d /root/.ros/rosdep/sources.cache ]; then
    rosdep update --include-eol-distros || rosdep update
  fi
  rosdep install --from-paths src --ignore-src -r -y --rosdistro melodic
  catkin_make -DCMAKE_BUILD_TYPE=Release
  chown -R "${HOST_UID}:${HOST_GID}" build devel src/yocs_velocity_smoother 2>/dev/null || true
'
