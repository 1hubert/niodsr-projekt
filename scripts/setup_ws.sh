#!/usr/bin/env bash
set -euo pipefail

set +u
source "/opt/ros/${ROS_DISTRO:-jazzy}/setup.bash"
set -u
rosdep update
rosdep install --from-paths src --ignore-src --rosdistro "${ROS_DISTRO:-jazzy}" -y
colcon build --symlink-install
