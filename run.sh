docker run -dit \
    --volume="$(pwd)/docker_shared/output:/root/share/output" \
    --volume="/mnt/data2/KC/dataset:/root/share/dataset" \
    --privileged \
    --network=host \
    --name="kc_ros1_ros2_brdige" \
    "ros1-ros2-bridge" \
    /bin/bash
