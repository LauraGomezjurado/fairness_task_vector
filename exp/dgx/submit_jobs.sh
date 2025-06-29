# conduct all jobs in background and log their output to a file.
nohup ./run_all_jobs.sh > run_all_jobs.log 2>&1 &

# detach the process from the terminal
disown %1