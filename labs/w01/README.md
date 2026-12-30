# W1 实验记录（12.30 – 1.05 · 启动周：环境与学习系统）

> 本周产出：可用实验环境 + 笔记库骨架 + 命令 50 条熟练清单
> 自测标准：口述 TCP/IP 四层职责与封装解封装全过程

## 完成清单

- [x] 实验环境：WSL2 Ubuntu 22.04（用户 xinaqin）+ EVE-NG（192.168.214.129）
- [x] GitHub 仓库：github.com/xinaqin/firstwork（已推送）
- [x] 笔记库骨架：notes/（索引、模板、命令 50 条清单）
- [ ] 命令 50 条：第 1 轮自测（1–10 条已测 ✓，每天 10 条继续）
- [ ] 概念卡片 2 张（TCP/IP 四层与封装、Linux 目录结构 FHS）
- [ ] 口述自测：TCP/IP 四层 + 封装/解封装全过程

---

## Day 1（12.30）· TCP/IP 四层与封装 + Linux 目录结构

### 我今天做了什么（命令 / 实验）
- 理论：TCP/IP 四层（应用层 → 传输层 → 网络层 → 网络接口层）与封装/解封装；做了 3 题自测 + 2 题补测
- Linux：FHS 目录结构速览（/etc /home /var /tmp /opt /proc /dev）
- 文件操作实验（10 条命令）：pwd、ls、cd、mkdir、touch、cp、mv、ln、rm、cat

### 验证结果（粘贴真实命令与输出）
```
$ ls -la
total 232
drwxr-x--- 16 xinaqin xinaqin  4096  6月 16  2026 .
  → 第 1 列 = 类型+权限：d 目录｜属主 rwx｜属组 r-x｜其他人 ---
  → 第 3 列 = 属主 xinaqin（不是文件名，文件名在最右边）

$ mkdir -p ~/drill/w1 && cd ~/drill/w1
$ touch a.txt && echo hello > a.txt && cp a.txt b.txt && mv b.txt c.txt && ln -s c.txt link_c
$ ls -li
total 8
409909 -rw-rw-r-- 1 xinaqin xinaqin 6 12月 30 17:10 a.txt
410189 -rw-rw-r-- 1 xinaqin xinaqin 6 12月 30 17:10 c.txt
410190 lrwxrwxrwx 1 xinaqin xinaqin 5 12月 30 17:10 link_c -> c.txt
  → c.txt(410189) 与 link_c(410190) inode 不同：软链接是独立文件，内容只是路径字符串；删 link_c 不影响 c.txt
  → a.txt 大小 6 字节 = "hello\n"

$ cat /etc/hostname
1
```

### 卡住的地方（报错原文）
- 第一轮自测把「五层模型的后四层」当成了 TCP/IP 四层，漏了 **应用层**；当时不知道 PDU 是什么
- 「MAC 逐跳变」第一轮答成「从帧变成比特」（答偏）→ 正确：MAC 只负责相邻一跳、每过路由器重写；IP 标端到端（NAT 会改源 IP）
- Linux：`ls -l` 第 1 列一开始以为是文件名，实际是「类型+权限」，`x` 是执行权限

### 一句话收获
四层 + 封装口诀：报文 → 段 → 包 → 帧 → 比特；IP 标两端、MAC 标下一跳。

---

## Day 2（12.31）· 待定
## Day 3（1.01）· 待定
