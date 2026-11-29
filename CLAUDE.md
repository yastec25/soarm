# SO-ARM101 digital twin — repo rules
- Stack: Ubuntu 24.04, ROS 2 Jazzy, Gazebo Harmonic, ros2_control, MoveIt 2. Never use ROS 1 or Gazebo Classic APIs.
- Workspace root: ~/soarm_ws. Repo root (cwd): ~/soarm_ws/src/soarm. Never edit build/, install/, log/.
- Build: cd ~/soarm_ws && colcon build --symlink-install --packages-up-to <pkg> && source install/setup.bash
- Test:  cd ~/soarm_ws && colcon test --packages-select <pkg> && colcon test-result --verbose
- Units SI, angles in radians, joint zero = arm straight up. Joint names: shoulder_pan, shoulder_lift, elbow_flex, wrist_flex, wrist_roll, gripper.
- Dependency rule: soarm_interfaces and soarm_description depend on no other soarm package. Only soarm_bringup may depend on everything.
- C++17, rclcpp, ament_cmake; Python 3.12, rclpy, ament_python. Declare every ROS parameter with a default.
- Add or update a test with every behaviour change. Run the build and tests before saying a task is done.
- Do not install apt packages or change ~/.bashrc without asking.
- Lab handouts live in ~/soarm_ws/soarm_labs/. When I name a lab, read 00_overview.md and that lab's file before acting, and follow its file list, code and Verification table exactly.

## Container rules (host is Ubuntu 20.04; ROS runs only in the soarm-dev container)
- Edit files on the host as usual. Never run ros2, colcon, rosdep, xacro, gz or python ROS code on the host.
- Run them through the wrapper from the repo root: `docker/rosx <command>`, e.g. `docker/rosx colcon build --symlink-install`.
  The wrapper's cwd is ~/soarm_ws inside the container, so the Build/Test lines above work as `docker/rosx colcon build ...`.
- If rosx reports that soarm-dev is not running, ask me to run docker/run.sh; do not start containers yourself.
- New apt dependencies go into docker/Dockerfile (and package.xml); tell me to run `docker/run.sh --rebuild`.
