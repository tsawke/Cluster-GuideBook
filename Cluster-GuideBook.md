# 使用 Slurm 计算集群

## 登录与资源选择

Slurm 负责为每个作业分配计算节点、处理器、内存和显卡。先从管理员处获取登录地址和允许使用的分区。下文的 `login.example.org` 与 `<user>` 分别代表登录节点和用户名。按所在机构的网络规定连接，首次连接时核对主机指纹。登录节点用于编辑文件、准备环境和提交任务，计算任务交给调度器。

```sh
ssh <user>@login.example.org
sinfo -o "%P %a %l %D %G"
squeue -u "$USER"
```

`sinfo` 的输出依次显示分区、可用状态、最长运行时间、节点数和可调度设备。星号标出默认分区。如果需要指定项目和分区，请在提交时附加 `--account=<project> --partition=<partition>`。

## 批量提交与交互检查

从本仓库根目录运行 `sbatch examples/cpu.sbatch`。记下返回的作业编号，用它查找输出文件 `slurm-<job-id>.out`。需要检查显卡时，确认分区支持相应的资源写法后提交 `sbatch examples/gpu.sbatch`。

```sh
squeue -j <job-id> -o "%.12i %.10T %.10M %R"
scontrol show job <job-id>
sacct -j <job-id> --format=JobID,State,Elapsed,MaxRSS,ExitCode
```

`squeue` 显示排队或运行中的任务。`sacct` 在启用作业记账的站点提供资源用量与退出码。确认编号后，使用 `scancel <job-id>` 取消自己的作业。需要交互检查时，可申请一个短时终端，结束后执行 `exit` 释放资源。

```sh
srun --nodes=1 --ntasks=1 --cpus-per-task=2 --mem=2G --time=00:10:00 --pty bash -l
```

## 软件环境

在集群允许的存储目录中创建 Conda 环境。批量任务通常不读取交互式终端的初始化文件。先加载站点提供的模块，再在脚本中显式激活环境。每次正式运行前保存依赖和实际启动参数。

```sh
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate <environment>
conda env export --from-history > environment.yml
python -V
```

若集群提供 Singularity，可用只读镜像固定软件版本。检查工作目录是否挂载，按需传入允许访问的数据目录。在已分配显卡的作业中，`--nv` 会将宿主机的 NVIDIA 驱动接口提供给容器。

```sh
singularity exec --nv image.sif nvidia-smi
```

## 检查深度学习框架

在已分配显卡的计算节点上，根据环境选择对应命令。PyTorch 返回当前进程可见的显卡数量，TensorFlow 列出可见设备。若结果为空，先核对作业的显卡配额、驱动与框架版本。

```sh
python -c "import torch; print(torch.cuda.device_count())"
python -c "import tensorflow as tf; print(tf.config.list_physical_devices('GPU'))"
```

## JupyterLab 和 Visual Studio Code

优先使用集群门户提供的交互式应用。在门户中选择分区、时间和资源，确认工作目录与批量作业一致。使用自行启动的 JupyterLab 时保留身份验证，只监听本机回环地址，按站点规定访问。结束工作后关闭应用，检查资源是否已释放。

## 常见故障

| 现象 | 检查方法 |
| --- | --- |
| 长时间排队 | 查看 `squeue` 的原因栏。资源不足时可缩小请求，配额限制则需检查项目余额。 |
| 内存不足 | 查看 `sacct` 中作业步骤的 `MaxRSS` 峰值，调整内存申请或减小批量。 |
| 超时 | 检查分区时间上限，拆分任务并保存可恢复的检查点。 |
| 找不到文件 | 在作业脚本中记录 `pwd`，确认输入文件位于计算节点可访问的存储上。 |
| 空间不足 | 同时检查容量和可创建的文件数，按站点规则将临时数据写入指定目录。 |
