#!/usr/bin/env bash
set -u

echo "=== ROS 2 environment ==="
echo "ROS_DISTRO=${ROS_DISTRO:-not sourced}"
echo "RMW_IMPLEMENTATION=${RMW_IMPLEMENTATION:-default}"

echo
echo "=== ROS 2 nodes ==="
ros2 node list 2>&1 || true

echo
echo "=== ROS 2 topics ==="
ros2 topic list 2>&1 || true

for topic in /cmd_vel /odom /tf /joint_states /scan /image_raw /camera_info /clock; do
  echo
  echo "=== $topic ==="
  ros2 topic info "$topic" 2>&1 || true
done

echo
echo "=== Done ==="
