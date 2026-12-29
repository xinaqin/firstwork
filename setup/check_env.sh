#!/usr/bin/env bash
# check_env.sh —— 在 Ubuntu(WSL) 里自检学习环境，输出给「验收 W1 环境」用
# 用法：wsl -d Ubuntu-22.04 -e bash /mnt/e/qwenwork/setup/check_env.sh
echo "== 用户 =="
echo "whoami=$(whoami)  HOME=${HOME}"
echo "普通用户: $(getent passwd | awk -F: '$3>=1000 && $3<65534 {printf "%s(%s) ", $1, $3}')"
echo "wsl.conf: $(tr '\n' ';' < /etc/wsl.conf 2>/dev/null || echo '(无)')"
echo "sudo: $(command -v sudo || echo none)"

echo "== 系统 =="
# shellcheck disable=SC1091
. /etc/os-release 2>/dev/null || true
echo "os=${PRETTY_NAME:-unknown}  kernel=$(uname -r)"
echo "python=$(python3 --version 2>&1)  git=$(git --version 2>&1)"
echo "pip=$(command -v pip3 || echo none)  ssh=$(command -v ssh || echo none)  curl=$(command -v curl || echo none)"
echo "crontab=$(command -v crontab || echo none)"

echo "== 网络 =="
echo "ip=$(hostname -I 2>/dev/null | tr '\n' ' ')"
echo "ping-223=$(ping -c1 -W2 223.5.5.5 >/dev/null 2>&1 && echo ok || echo FAIL)"
echo "http-archive=$(curl -sI -m 8 http://archive.ubuntu.com/ubuntu/ 2>&1 | head -1 | tr -d '\r')"
echo "https-mirror=$(curl -sI -m 8 https://mirrors.aliyun.com/ 2>&1 | head -1 | tr -d '\r')"
echo "dns=$(getent hosts archive.ubuntu.com 2>/dev/null | head -1 | awk '{print $1}')"

echo "== 学习目录 =="
echo "learn=$(ls -ld "$HOME/learn" 2>&1)"
mnt_e_list="$(cd /mnt/e/qwenwork 2>/dev/null && printf '%s;' * | cut -c1-160)"
echo "mnt-e=${mnt_e_list:-未挂载或为空}"
echo "ssh-key=$(ls "$HOME/.ssh/id_ed25519.pub" 2>/dev/null || echo none)"
echo "done"
