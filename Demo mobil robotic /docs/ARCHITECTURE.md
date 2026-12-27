# System Architecture

## Main data paths

### Velocity command path

1. A ROS 2 publisher sends `geometry_msgs/msg/Twist` on `/cmd_vel`.
2. `ros_gz_bridge` converts the ROS message to the Gazebo Transport message configured for the robot.
3. Gazebo receives the command through the robot's command-velocity interface.
4. The simulated differential-drive system changes wheel motion and robot pose.

### Odometry path

1. The Gazebo simulation produces odometry.
2. The bridge converts the Gazebo odometry message to `nav_msgs/msg/Odometry`.
3. ROS 2 exposes the result on `/odom`.
4. RViz2 can use the odometry and TF data for visualisation.

**Scope note:** The odometry in this project is supplied by the simulation/plugin and bridged to ROS 2. It is not a wheel-encoder odometry estimator implemented by the project author.

### Sensor paths

The bridge configuration exposes the following ROS 2 topics:

| ROS 2 topic | ROS message type | Purpose |
|---|---|---|
| `/scan` | `sensor_msgs/msg/LaserScan` | 2D LiDAR ranges |
| `/image_raw` | `sensor_msgs/msg/Image` | Camera image |
| `/camera_info` | `sensor_msgs/msg/CameraInfo` | Camera calibration metadata |
| `/joint_states` | `sensor_msgs/msg/JointState` | Simulated joint positions/velocities |
| `/tf` | `tf2_msgs/msg/TFMessage` | Dynamic transforms |
| `/odom` | `nav_msgs/msg/Odometry` | Simulated odometry |

## Bridge direction

- `/cmd_vel`: ROS 2 to Gazebo
- `/odom`, `/tf`, `/joint_states`, `/camera_info`, `/image_raw`, `/scan`: Gazebo to ROS 2

The exact Gazebo topic names are model- and world-specific. The workspace bridge configuration used the `andino` entity name.
