#!/usr/bin/perl
# 错误统计结果
# 来源日志文件: /workspace/test.log
# 总行数: 12

# 错误统计:
# error: 4 次
# exception: 1 次
# fail: 1 次

# 错误统计哈希表
my %error_stats = (
    'error' => 4,
    'exception' => 1,
    'fail' => 1,
);

# 总错误数
my $total_errors = 6;

print "错误统计完成\n";
print "总错误数: $total_errors\n";
for my $type (sort keys %error_stats) {
    print "$type: $error_stats{$type} 次\n";
}
