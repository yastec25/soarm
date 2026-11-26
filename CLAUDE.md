## Container rules (host is Ubuntu 20.04; ROS runs only in the soarm-dev container)
- Edit files on the host as usual. Never run ros2, colcon, rosdep, xacro, gz or python ROS code on the host.
- Run them through the wrapper from the repo root: `docker/rosx <command>`, e.g. `docker/rosx colcon build --symlink-install`.
- If rosx reports that soarm-dev is not running, ask me to run docker/run.sh; do not start containers yourself.
- New apt dependencies go into docker/Dockerfile (and package.xml); tell me to run `docker/run.sh --rebuild`.
