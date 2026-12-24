# Computing cluster guide

[Chinese guide](Cluster-GuideBook.md)

This guide explains how to submit and monitor jobs on a cluster that uses the Slurm scheduler. Check the login address, account, partitions and resource limits with your cluster operator.

## Check the scheduler

From the repository root on a login node, run `sinfo` and choose an available partition. Submit `sbatch examples/cpu.sbatch`, then run `squeue -u "$USER"`. Open `slurm-<job-id>.out` in the submission directory to confirm the job ran on a compute node. If your site has no default partition, pass `--partition=<partition>` to `sbatch`.

For a node with an NVIDIA GPU, submit [the GPU example](examples/gpu.sbatch) after checking your allocation. It reports the devices visible to your job. Use `sacct -j <job-id>` to inspect the final state and `scancel <job-id>` to stop your own job.
