# niodsr-projekt

## Quick start

From this directory:

```bash
docker compose build
docker compose up
```

The default `gui` profile starts a virtual X display and publishes noVNC at
<http://localhost:6080/vnc.html>. This is the recommended mode on macOS and
Windows and is also portable on Ubuntu.

Open another terminal to use the ROS workspace:

```bash
docker compose exec ros bash
source /opt/ros/jazzy/setup.bash
source /workspaces/ros2_multi_os/install/setup.bash 2>/dev/null || true
```

Build the workspace after adding packages:

```bash
docker compose exec ros bash -lc \
  'source /opt/ros/jazzy/setup.bash && colcon build --symlink-install'
```
