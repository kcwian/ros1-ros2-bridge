FROM ros:foxy

ENV DEBIAN_FRONTEND=noninteractive

# ---------- Install ROS 1 Noetic ----------
RUN apt update && apt install -y \
    curl gnupg2 lsb-release build-essential \
    python3-pip python3-colcon-common-extensions \
    python3-vcstool cmake git wget

RUN echo "deb http://packages.ros.org/ros/ubuntu focal main" > /etc/apt/sources.list.d/ros1-latest.list && \
    curl -s https://raw.githubusercontent.com/ros/rosdistro/master/ros.key | apt-key add -

RUN apt update && apt install -y ros-noetic-desktop-full

# Source both ROS 1 and ROS 2 in bashrc
RUN echo "source /opt/ros/noetic/setup.bash" >> ~/.bashrc && \
    echo "source /opt/ros/foxy/setup.bash" >> ~/.bashrc

# Initialize rosdep (required for ros1_bridge)

# Default shell
CMD ["bash"]

