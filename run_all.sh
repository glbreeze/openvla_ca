#!/bin/bash

conda activate libero

echo "Starting LIBERO dataset regeneration..."

nohup python experiments/robot/libero/regenerate_libero_dataset.py \
    --libero_task_suite libero_10 \
    --libero_raw_data_dir /home/asus/Research/datasets/libero_datasets/libero_10 \
    --libero_target_dir /home/asus/Research/datasets/libero_cam/libero_10_no_noops \
    > libero_regen_10.out 2>&1 &

nohup python experiments/robot/libero/regenerate_libero_dataset.py \
    --libero_task_suite libero_spatial \
    --libero_raw_data_dir /home/asus/Research/datasets/libero_datasets/libero_spatial \
    --libero_target_dir /home/asus/Research/datasets/libero_cam/libero_spatial_no_noops \
    > libero_regen_10.out 2>&1 &

echo "All jobs launched."