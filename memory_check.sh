#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：Assistant
# 日期：$(date)

# 显示内存使用情况
echo "系统内存使用情况报告"
echo "生成时间：$(date)"
echo "=================================="

# 使用 free 命令获取内存信息
free -h

echo ""
echo "详细内存信息："
echo "=================================="
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "内存使用率百分比："
echo "=================================="
# 计算内存使用率
total_mem=$(free | awk 'NR==2{print $2}')
used_mem=$(free | awk 'NR==2{print $3}')
mem_percentage=$(echo "scale=2; $used_mem/$total_mem * 100" | bc)
echo "内存使用率: ${mem_percentage}%"

echo ""
echo "内存使用最高的进程："
echo "=================================="
ps aux --sort=-%mem | head -11

echo ""
echo "报告生成完成。"