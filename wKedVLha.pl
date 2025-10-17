#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
# 源日志文件: /workspace/sample.log
# 错误模式: ERROR
# 错误总数: 3

# 错误详情:
my @errors = (
    "2023-10-01 10:01:00 ERROR Failed to connect to database",
    "2023-10-01 10:03:00 ERROR Authentication failed",
    "2023-10-01 10:07:00 ERROR File not found",
);

# 打印错误统计
print "日志文件 '/workspace/sample.log' 中的错误总数: " . (@errors) . "\n";
print "错误详情:\n";
foreach my $error (@errors) {
    print "  $error\n";
}
