#!/usr/bin/env bash
set -euo pipefail

docker compose run --rm champ bash -lc '
  cd /root/champ_ws
  source /root/champ_ws/devel/setup.bash
  rospack find champ
  rospack find champ_config
  rospack find champ_teleop
  roslaunch --nodes champ_config bringup.launch
  roslaunch --nodes champ_config gazebo.launch
'
