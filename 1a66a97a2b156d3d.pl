#!/usr/bin/perl
use strict;
use warnings;

# 日志文件路径
my $log_file = shift || "sample.log";

# 检查文件是否存在
unless (-e $log_file) {
    die "错误: 日志文件 '$log_file' 不存在\n";
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!\n";

# 统计错误次数
my $error_count = 0;
my %error_types;

while (my $line = <$fh>) {
    chomp($line);
    if ($line =~ /ERROR/) {
        $error_count++;
        # 提取错误类型（ERROR 后面的内容）
        if ($line =~ /ERROR\s+(\S+)/) {
            $error_types{$1}++;
        }
    }
}

close($fh);

# 输出结果
print "=" x 50 . "\n";
print "日志文件错误统计报告\n";
print "=" x 50 . "\n";
print "日志文件: $log_file\n";
print "总错误次数: $error_count\n";
print "\n";

if (%error_types) {
    print "错误类型分布:\n";
    print "-" x 30 . "\n";
    foreach my $type (sort keys %error_types) {
        printf "%-25s : %d\n", $type, $error_types{$type};
    }
} else {
    print "未发现具体错误类型。\n";
}

print "=" x 50 . "\n";
