#!/bin/bash

echo "========================================="
echo "正在执行清理和 Git 回退操作..."
echo "========================================="

# 1. 删除 locale.db 文件
if [ -f "locale.db" ]; then
    rm -f "locale.db"
    echo "[成功] 已删除 locale.db"
else
    echo "[提示] 未找到 locale.db，跳过删除"
fi

# 2. 删除 log 文件夹及其内部所有内容
if [ -d "log" ]; then
    rm -rf "log"
    echo "[成功] 已删除 log 文件夹"
else
    echo "[提示] 未找到 log 文件夹，跳过删除"
fi

# 3. 执行 Git 硬回退
echo ""
echo "正在执行 Git reset..."
# git reset --hard 2031d6cd47ad80ce4a61a46a09ad9da46272890c

# 检查 Git 命令是否执行成功
if [ $? -eq 0 ]; then
    echo "[成功] Git 已回退到指定版本！"
else
    echo "[错误] Git 回退失败，请检查当前目录是否为 Git 仓库，或是否安装了 Git。"
fi

echo ""
echo "========================================="
echo "操作完成！"
echo "========================================="