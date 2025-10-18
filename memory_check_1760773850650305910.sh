#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：Assistant
# 日期：$(date)

echo "系统内存使用情况报告"
echo "====================="
echo "生成时间: $(date)"
echo ""

# 显示内存使用情况
echo "内存使用详情："
free -h
echo ""

# 显示内存使用百分比
echo "内存使用百分比："
free | awk 'NR==2{printf "内存使用率: %.2f%%\n", $3*100/$2 }'

# 显示交换分区使用情况
echo ""
echo "交换分区使用情况："
free -h | grep -i swap

# 显示详细的内存信息
echo ""
echo "详细内存信息："
cat /proc/meminfo | head -10

echo ""
echo "脚本执行完成！"
