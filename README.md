# Learn ROS 2

# Smoke test

```bash
# Terminal 1 — start the container
~/bin/ros2-jazzy.sh

# Inside the container:
source /opt/ros/jazzy/setup.bash
ros2 run demo_nodes_cpp talker
```

```bash
# Terminal 2 — open another shell into the same container
docker exec -it ros2-jazzy bash
source /opt/ros/jazzy/setup.bash
ros2 run demo_nodes_py listener
```

You should see the listener printing "I heard: Hello World: N" messages.

Now try RViz to confirm GUI + GPU work:

```bash
# Inside the container
rviz2
```

A window should pop up on your Debian desktop. If it does, you're fully set up.
