#!/usr/bin/env bash
set -euo pipefail

set +u
source "/opt/ros/${ROS_DISTRO:-jazzy}/setup.bash"
set -u
if [[ -f install/setup.bash ]]; then
  source install/setup.bash
fi

if [[ "${DISPLAY_MODE:-gui}" == "gui" ]]; then
  /opt/ros2-multi-os/scripts/start-display.sh &
  display_pid=$!
  trap 'kill "$display_pid" 2>/dev/null || true' EXIT
fi

echo "ROS 2 ${ROS_DISTRO:-jazzy} container ready."
echo "DISPLAY=${DISPLAY:-unset} ROS_DOMAIN_ID=${ROS_DOMAIN_ID:-unset}"
exec sleep infinity
