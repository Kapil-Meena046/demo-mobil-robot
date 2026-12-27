# Development Log

## Environment

- Host: Apple Silicon Mac
- VM: UTM, Ubuntu 24.04 ARM64
- ROS 2: Jazzy
- Simulator: Gazebo Harmonic / Gazebo Sim 8
- Workspace: `~/robotics_learning/andino_ws`

## Completed and verified

- Created and built the ROS 2 workspace.
- Built the Andino-related packages from source in the workspace.
- Adapted the workspace copy of the Gazebo launch file so Nav2 package lookup occurs only when Nav2 is enabled.
- Confirmed the launch file arguments with `--show-args`.
- Launched the Andino simulation in Gazebo.
- Opened RViz2 separately using the provided RViz configuration.
- Used Gazebo Teleop to move the robot.
- Verified `/cmd_vel` and sent forward, rotation, and stop commands.
- Verified `/odom` messages with `nav_msgs/msg/Odometry`.
- Verified `/scan` messages with `sensor_msgs/msg/LaserScan`.
- Verified `/joint_states`, `/image_raw`, `/camera_info`, `/tf`, and `/tf_static` topics were available in the running system.
- Observed that the Gazebo simulation must be playing for simulation-time-driven messages to update.

## Debugging example: missing Nav2 dependency

The upstream launch file attempted to resolve `nav2_bringup` even when Nav2 was disabled. Since Nav2 was not installed, launch failed before the simulation started.

The workspace copy was adjusted to use a launch substitution for `nav2_bringup` only in the Nav2 launch path. The modified Python file compiled, the package rebuilt, and the simulation launched with `nav2:=False`.

## Debugging example: no incoming messages

The ROS topics and bridge appeared present, but odometry messages were not advancing. The cause was a paused Gazebo simulation. Pressing Play advanced simulation time and messages resumed.

## Not yet completed

- Custom ROS 2 Python/C++ nodes
- SLAM Toolbox
- Nav2
- Physical hardware integration
- Sensor calibration
- rosbag recording/replay workflow
