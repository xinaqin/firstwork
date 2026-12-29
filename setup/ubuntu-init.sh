#!/usr/bin/env bash
# ubuntu-init.sh —— 首次进入 WSL Ubuntu 后执行的初始化脚本（可重复运行，幂等）
# 用法（在 Ubuntu 终端里）：
#   cd /mnt/e/qwenwork/setup && bash ubuntu-init.sh
set -euo pipefail

echo "[1/4] 更新软件源并安装基础工具（第一次约 3-5 分钟）..."
sudo DEBIAN_FRONTEND=noninteractive apt-get update -y
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
  git curl wget vim nano less tree jq \
  net-tools iproute2 iputils-ping dnsutils traceroute tcpdump \
  python3 python3-pip python3-venv \
  build-essential ca-certificates \
  htop tmux unzip zip
sudo apt-get clean

echo "[2/4] 创建学习目录并建立快捷方式 ~/learn -> E:\\qwenwork ..."
mkdir -p "$HOME/labs" "$HOME/notes"
if [ ! -e "$HOME/learn" ]; then
  ln -s /mnt/e/qwenwork "$HOME/learn"
fi

echo "[3/4] 生成 SSH 密钥（已存在则跳过；用于 GitHub）..."
if [ ! -f "$HOME/.ssh/id_ed25519" ]; then
  mkdir -p "$HOME/.ssh"
  chmod 700 "$HOME/.ssh"
  ssh-keygen -t ed25519 -C "wsl-learning" -f "$HOME/.ssh/id_ed25519" -N ""
fi
echo "----- 请把下面这一整行公钥复制到 GitHub → Settings → SSH and GPG keys → New SSH key -----"
cat "$HOME/.ssh/id_ed25519.pub"
echo "--------------------------------------------------------------------------------------------"

OS_NAME="$(grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2- | tr -d '"')"
echo "[4/4] 环境自检："
echo "  OS      : ${OS_NAME}"
echo "  内核    : $(uname -r)"
echo "  Python  : $(python3 --version)"
echo "  git     : $(git --version)"
echo "  共享目录: $(ls -d "$HOME/learn" 2>/dev/null || echo '未建立，请检查 /mnt/e 是否挂载')"

echo
echo "完成。最后两步手动做（只做一次）："
echo '  git config --global user.name  "你的名字"'
echo '  git config --global user.email "你的邮箱"'
