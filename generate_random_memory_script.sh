#!/bin/bash

# 生成随机命名的内存检查脚本

# 生成随机文件名
random_filename="memory_check_$(date +%s)_$$.sh"

# 将内存检查脚本内容写入随机命名的文件
cat > "$random_filename" << 'EOF'
#!/bin/bash

# 脚本：检查系统内存使用情况
# 生成时间：$(date)

echo "系统内存使用情况报告"
echo "========================"
echo "生成时间: $(date)"
echo ""

# 使用free命令获取内存信息
echo "内存使用详情："
free -h

echo ""
echo "内存使用百分比："
# 获取内存使用百分比
mem_usage=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo "总内存使用率: $mem_usage"

echo ""
echo "详细内存信息："
cat /proc/meminfo | head -10

echo ""
echo "内存使用最高的进程："
ps aux --sort=-%mem | head - 6

echo ""
echo "检查完成！"
EOF

# 给脚本添加执行权限
chmod +x "$random_filename"

echo "内存检查脚本已生成并保存到: $random_filename"
echo "文件位置: $(pwd)/$random_filename"