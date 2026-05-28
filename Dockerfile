ARG BASE_IMAGE=osrf/ros:melodic-desktop-full
FROM ${BASE_IMAGE}

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ENV DEBIAN_FRONTEND=noninteractive
ARG ROS_DISTRO=melodic
ARG WORKSPACE=/root/champ_ws

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash-completion \
    ca-certificates \
    git \
    libgl1-mesa-dri \
    libgl1-mesa-glx \
    libglu1-mesa \
    mesa-utils \
    fluxbox \
    python-catkin-tools \
    python-rosdep \
    python-vcstool \
    ros-melodic-amcl \
    ros-melodic-base-local-planner \
    ros-melodic-dwa-local-planner \
    ros-melodic-ecl-threads \
    ros-melodic-global-planner \
    ros-melodic-gmapping \
    ros-melodic-hector-gazebo-plugins \
    ros-melodic-hector-mapping \
    ros-melodic-hector-sensors-description \
    ros-melodic-joint-state-publisher-gui \
    ros-melodic-joy \
    ros-melodic-map-server \
    ros-melodic-move-base \
    ros-melodic-navfn \
    ros-melodic-octomap \
    ros-melodic-octomap-server \
    ros-melodic-pointcloud-to-laserscan \
    ros-melodic-robot-localization \
    ros-melodic-ros-controllers \
    ros-melodic-rosserial \
    ros-melodic-rosserial-python \
    ros-melodic-velodyne-gazebo-plugins \
    ros-melodic-yocs-velocity-smoother \
    x11-utils \
    && rm -rf /var/lib/apt/lists/*

RUN rosdep init 2>/dev/null || true
RUN rosdep update --include-eol-distros || rosdep update

COPY docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh \
    && echo "[ -f ${WORKSPACE}/devel/setup.bash ] && source ${WORKSPACE}/devel/setup.bash" >> /root/.bashrc

WORKDIR ${WORKSPACE}
ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]
