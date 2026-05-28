#!/usr/bin/env bash
set -e

source "/opt/ros/${ROS_DISTRO:-melodic}/setup.bash"

if [ -f "/root/champ_ws/devel/setup.bash" ]; then
  source /root/champ_ws/devel/setup.bash
fi

exec "$@"
