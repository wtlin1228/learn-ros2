FROM osrf/ros:jazzy-desktop-full

# Avoid interactive prompts during apt installs
ENV DEBIAN_FRONTEND=noninteractive

# Extra tools that make life easier
RUN apt-get update && apt-get install -y --no-install-recommends \
    vim \
    nano \
    tmux \
    git \
    wget \
    curl \
    python3-pip \
    python3-colcon-common-extensions \
    python3-rosdep \
    bash-completion \
    less \
    iputils-ping \
    net-tools \
 && rm -rf /var/lib/apt/lists/*

# Set up rosdep (already initialized in base image, just update)
RUN rosdep update || true

# Auto-source ROS and the workspace in every interactive shell
RUN echo "source /opt/ros/jazzy/setup.bash" >> /root/.bashrc \
 && echo "source /root/ros2_ws/install/setup.bash 2>/dev/null || true" >> /root/.bashrc \
 && echo "export ROS_DOMAIN_ID=0" >> /root/.bashrc \
 && echo "export ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST" >> /root/.bashrc

# A friendlier prompt so you know you're in the ROS container
RUN echo 'export PS1="\[\e[32m\][ros2-jazzy]\[\e[0m\] \w \$ "' >> /root/.bashrc

# Helpful aliases
RUN echo "alias ll='ls -lah'" >> /root/.bashrc \
 && echo "alias cb='cd /root/ros2_ws && colcon build --symlink-install'" >> /root/.bashrc \
 && echo "alias cbp='cd /root/ros2_ws && colcon build --symlink-install --packages-select'" >> /root/.bashrc \
 && echo "alias sw='source /root/ros2_ws/install/setup.bash'" >> /root/.bashrc

# Default working directory when you enter the container
WORKDIR /root/ros2_ws

# Use the base image's entrypoint (it sources ROS for non-interactive commands)
CMD ["bash"]