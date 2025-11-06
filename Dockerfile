# 选择基础镜像（scratch 是一个空镜像，适合静态编译的二进制，可最小化镜像体积）
FROM scratch

# 镜像元数据标签
LABEL maintainers="Kubernetes Authors"
LABEL description="NFS subdir external provisioner"

# 定义构建参数（指定本地二进制文件路径）
ARG binary=./bin/nfs-subdir-external-provisioner

# 复制本地二进制文件到镜像中
COPY ${binary} /nfs-subdir-external-provisioner

# 指定容器启动时的入口程序
ENTRYPOINT ["/nfs-subdir-external-provisioner"]
