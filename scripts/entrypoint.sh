#!/usr/bin/env bash
set -euo pipefail

set +u
source "/opt/ros/${ROS_DISTRO:-jazzy}/setup.bash"
set -u
exec "$@"
