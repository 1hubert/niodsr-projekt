FROM osrf/ros:jazzy-desktop-full

ENV DEBIAN_FRONTEND=noninteractive \
    ROS_DISTRO=jazzy \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    DISPLAY=:99

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash-completion \
    build-essential \
    git \
    fluxbox \
    net-tools \
    novnc \
    python3-colcon-common-extensions \
    python3-pip \
    python3-rosdep \
    python3-setuptools \
    python3-wheel \
    ros-jazzy-rmw-cyclonedds-cpp \
    websockify \
    x11vnc \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --create-home --shell /bin/bash --groups video ros-user \
    && echo 'ros-user ALL=(root) NOPASSWD:ALL' > /etc/sudoers.d/ros-user \
    && chmod 0440 /etc/sudoers.d/ros-user

COPY scripts /opt/ros2-multi-os/scripts
RUN chmod +x /opt/ros2-multi-os/scripts/*.sh

WORKDIR /workspaces/ros2_multi_os
RUN mkdir -p src build install log \
    && chown -R ros-user:ros-user /workspaces/ros2_multi_os /opt/ros2-multi-os

USER ros-user
COPY --chown=ros-user:ros-user .bashrc /home/ros-user/.bashrc

ENTRYPOINT ["/opt/ros2-multi-os/scripts/entrypoint.sh"]
