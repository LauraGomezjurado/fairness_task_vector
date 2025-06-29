#!/bin/bash

JOB_FILE_DIR="seed_ablation"

for job_script in ${JOB_FILE_DIR}/*.sh; do

  # extract job name
  job_name="${job_script##*/}"
  job_name="${job_name%.sh}"

  echo "Running ${job_name}..."

  # execute job and log output
  ./"${job_script}" > "logs/${job_name}.log" 2>&1 &
  wait $!

  if [ $? -ne 0 ]; then
    echo "${job_name} failed. Exiting."
    exit 1
  fi

  echo "${job_name} completed successfully."
done

echo "All jobs completed successfully."