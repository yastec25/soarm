FROM osrf/ros:jazzy-desktop-full

ARG USERNAME=dev
ARG USER_UID=1000
ARG USER_GID=1000
ENV DEBIAN_FRONTEND=noninteractive

# Everything Labs 1-12 install with apt, done once here
RUN apt-get update && apt-get install -y --no-install-recommends \
      ros-dev-tools ros-jazzy-ros-gz ros-jazzy-gz-ros2-control \
      ros-jazzy-ros2-control ros-jazzy-ros2-controllers ros-jazzy-xacro \
      ros-jazzy-joint-state-publisher-gui ros-jazzy-cv-bridge ros-jazzy-moveit \
      ros-jazzy-rqt-image-view liburdfdom-tools python3-opencv python3-pip python3-serial \
      sudo git less nano bash-completion gdb mesa-utils \
    && rm -rf /var/lib/apt/lists/*

# Ubuntu 24.04 images ship a user 'ubuntu' with UID 1000: remove it, then mirror the host user
RUN if id -u ubuntu >/dev/null 2>&1; then userdel -r ubuntu; fi \
 && groupadd --gid ${USER_GID} ${USERNAME} \
 && useradd -m -s /bin/bash --uid ${USER_UID} --gid ${USER_GID} ${USERNAME} \
 && usermod -aG dialout,video ${USERNAME} \
 && echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME}

ENV ROS_DOMAIN_ID=42 \
    ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST \
    QT_X11_NO_MITSHM=1

USER ${USERNAME}
RUN rosdep update \
 && echo 'source /opt/ros/jazzy/setup.bash' >> ~/.bashrc \
 && echo '[ -f ~/soarm_ws/install/setup.bash ] && source ~/soarm_ws/install/setup.bash' >> ~/.bashrc \
 && echo "alias cb='cd ~/soarm_ws && colcon build --symlink-install --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_EXPORT_COMPILE_COMMANDS=ON && source install/setup.bash'" >> ~/.bashrc \
 && echo "alias sw='source ~/soarm_ws/install/setup.bash'" >> ~/.bashrc
WORKDIR /home/${USERNAME}/soarm_ws
