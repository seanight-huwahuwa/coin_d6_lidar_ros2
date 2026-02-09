import os
from launch import LaunchDescription
from launch.actions import ExecuteProcess


def generate_launch_description():
    ld = LaunchDescription()

    # Get current working directory
    current_dir = os.getcwd()

    # Launch rviz2 and load configuration file
    rviz2_node = ExecuteProcess(
        cmd=["rviz2", "-d", os.path.join(current_dir, "rviz.rviz")], output="screen"
    )

    ld.add_action(rviz2_node)

    return ld
