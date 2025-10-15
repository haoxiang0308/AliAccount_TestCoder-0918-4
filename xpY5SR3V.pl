#!/usr/bin/perl
use strict;
use warnings;

# 错误统计结果
# 总错误数: 7

my %error_stats = (
    'CRITICAL' => 1,
    'ERROR' => 4,
    'WARNING' => 2,
);

# 打印统计结果
print "错误统计结果:\n";
for my $type (sort keys %error_stats) {
    print "$type: $error_stats{$type}\n";
}
print "总计错误数: 7\n";
