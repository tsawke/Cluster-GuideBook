# 集群使用手册

[English](README.en.md) | [完整手册](Cluster-GuideBook.md)

这份手册介绍如何在使用 Slurm 作业调度系统的计算集群上申请资源、提交任务、查看日志和排查失败原因。示例使用占位主机和默认分区。请先查阅所在集群的账号、网络、配额与分区要求。

初次使用建议从[单节点示例](examples/cpu.sbatch)开始，确认调度和日志正常后，再按需运行[显卡检查](examples/gpu.sbatch)。两个示例都只输出环境信息。
