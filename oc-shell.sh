#!/usr/bin/env bash

# --- 配置区域 ---
# 请在这里填入你正在运行的 OpenClaw 容器名称
# CONTAINER_NAME="openclaw-container"
CONTAINER_NAME="openclaw-openclaw-gateway-1"
# ----------------

# 获取正在运行的容器 ID
RUNNING_ID=$(docker ps -qf "name=^${CONTAINER_NAME}$")

if [ -z "$RUNNING_ID" ]; then
    echo "错误: 容器 '${CONTAINER_NAME}' 未在运行。"
    echo "请先使用 'docker run' 或 'docker-compose up' 启动容器。"
    exit 1
fi

# 如果后面有跟参数（比如 oc-shell skills help），就直接在容器内执行该命令
# 如果没有参数，就进入 bash
if [ $# -gt 0 ]; then
    docker exec -it "$RUNNING_ID" "$@"
else
    echo "正在进入容器: ${CONTAINER_NAME}..."
    docker exec -it "$RUNNING_ID" bash
fi
