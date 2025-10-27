#!/bin/bash

# 创建包含内存检查脚本的随机命名文件

# 生成随机文件名
random_filename="memory_check_$(date +%s%N).sh"

# 内存检查脚本内容
cat > "$random_filename" << 'EOF'
#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：AI Assistant
# 日期：$(date)

echo "系统内存使用情况报告"
echo "生成时间: $(date)"
echo "================================"

# 显示总内存、已用内存和可用内存
echo "内存总量:"
free -h | grep "Mem" | awk '{print $2}'

echo "已用内存:"
free -h | grep "Mem" | awk '{print $3}'

echo "可用内存:"
free -h | grep "Mem" | awk '{print $4}'

echo "内存使用率:"
free | grep "Mem" | awk '{printf("%.2f%%\n"), $3/$2 * 100.0}'

echo "详细内存信息:"
free -h

echo "================================"
echo "报告生成完成"
EOF

# 设置脚本执行权限
chmod +x "$random_filename"

echo "内存检查脚本已保存到随机命名的文件: $random_filename"
echo "文件路径: $(pwd)/$random_filename"