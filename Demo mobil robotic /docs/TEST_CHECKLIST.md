# Verification Checklist

Run these checks while Gazebo is running and the simulation is playing.

- [ ] `ros2 topic list` shows the expected topics.
- [ ] `ros2 topic info /cmd_vel` reports a subscriber.
- [ ] `ros2 topic info /odom` reports a publisher.
- [ ] `ros2 topic echo /odom --once` returns an odometry message.
- [ ] `ros2 topic echo /scan --once` returns a LaserScan message.
- [ ] `ros2 topic echo /joint_states --once` returns joint state data.
- [ ] `ros2 topic echo /image_raw --once` returns an image message (large output; use `--once`).
- [ ] Sending a small forward command moves the simulated robot.
- [ ] Sending a zero Twist stops the robot.
- [ ] RViz2 displays the robot and available sensor data.
- [ ] Confirm the simulation clock advances on `/clock`.

Do not mark a check complete unless you personally run it in the current environment.
