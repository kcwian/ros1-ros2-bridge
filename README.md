### Update rosbags-convert package

sudo apt update
sudo apt install software-properties-common -y
sudo add-apt-repository ppa:deadsnakes/ppa
sudo apt update
sudo apt install python3.10 python3.10-venv python3.10-distutils -y
python3.10 -m venv ~/rosbags_venv
source ~/rosbags_venv/bin/activate
pip install --upgrade pip setuptools wheel
git clone -b foxy https://github.com/ros2/rosbag2.git
pip install .

