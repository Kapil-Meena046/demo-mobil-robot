# Interview Notes

## Project summary

I configured and tested a differential-drive mobile robot simulation using ROS 2 Jazzy and Gazebo Harmonic. I worked with the ROS–Gazebo bridge, launched the robot in Gazebo, visualised it in RViz2, tested velocity commands, and inspected odometry, LiDAR, camera, joint-state, and TF topics.

## Questions to prepare

1. What is ROS 2?
2. What is the difference between a node and a topic?
3. What are publishers and subscribers?
4. What is the purpose of `geometry_msgs/msg/Twist`?
5. What is the difference between `/cmd_vel` and `/odom`?
6. What does `ros_gz_bridge` do?
7. What is the difference between Gazebo and RViz2?
8. What is a differential-drive robot?
9. What information is contained in `nav_msgs/msg/Odometry`?
10. What does `sensor_msgs/msg/LaserScan` contain?
11. What is TF2 used for?
12. Why does simulation time matter?
13. How did you diagnose a topic that existed but was not publishing new data?
14. Why did the launch file fail when Nav2 was disabled?
15. What is the difference between URDF, Xacro, and SDF?

## Be precise about personal contribution

Accurate:
- Configured the ROS 2/Gazebo environment.
- Adapted a workspace launch-file dependency lookup.
- Launched and tested the simulation.
- Inspected ROS topics and sensor messages.
- Tested velocity commands and RViz visualisation.

Do not claim:
- Original design of the Andino robot.
- Custom C++ ROS 2 application development.
- Custom motor drivers or encoder odometry.
- SLAM, Nav2, or autonomous navigation.
- Physical robot assembly or testing.
