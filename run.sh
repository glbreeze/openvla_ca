#!/bin/bash

echo "Starting LIBERO dataset regeneration..."

nohup python experiments/robot/libero/regenerate_libero_dataset.py \
    --libero_task_suite libero_object \
    --libero_raw_data_dir /home/asus/Research/datasets/libero_datasets/libero_object \
    --libero_target_dir /home/asus/Research/datasets/libero_cam/libero_object_no_noops \
    > libero_regen_object.out 2>&1 &

nohup python experiments/robot/libero/regenerate_libero_dataset.py \
    --libero_task_suite libero_goal \
    --libero_raw_data_dir /home/asus/Research/datasets/libero_datasets/libero_goal \
    --libero_target_dir /home/asus/Research/datasets/libero_cam/libero_goal_no_noops \
    > libero_regen_goal.out 2>&1 &

echo "All jobs launched."