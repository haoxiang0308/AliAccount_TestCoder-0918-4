#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /path/to/logfile.log\n";
    print "如果未指定错误模式，默认会查找包含 'error', 'Error', 'ERROR', 'fail', 'Fail', 'FAIL' 的行\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|Error|ERROR|fail|Fail|FAIL';

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在!\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp $line;
    # 检查是否包含错误模式
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "错误总数: $error_count\n";

if (@error_lines) {
    print "\n错误详情:\n";
    for my $i (0 .. $#error_lines) {
        print (($i + 1) . ". $error_lines[$i]\n");
    }
}

# 生成随机文件名
my $random_filename = "log_stats_" . int(rand(10000)) . "_" . time() . ".pl";

# 创建包含统计结果的脚本
open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志分析统计结果\n";
print $out_fh "# 生成时间: " . localtime() . "\n\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_pattern = '$error_pattern';\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \@errors = (\n";

for my $error (@error_lines) {
    $error =~ s/\\/\\\\/g;  # 转义反斜杠
    $error =~ s/"/\\"/g;    # 转义双引号
    print $out_fh "    \"$error\",\n";
}

print $out_fh ");\n\n";
print $out_fh "print \"日志文件: \$log_file\\n\";\n";
print $out_fh "print \"错误模式: \$error_pattern\\n\";\n";
print $out_fh "print \"错误总数: \$total_errors\\n\";\n";
print $out_fh "print \"\\n错误详情:\\n\";\n";
print $out_fh "for my \$i (0 .. \$#errors) {\n";
print $out_fh "    print ((\$i + 1) . \". \$errors[\$i]\\n\");\n";
print $out_fh "}\n";

close($out_fh);

print "\n统计结果已保存到: $random_filename\n";

# 如果需要，也可以创建一个简单的测试日志文件
if ($log_file eq "test.log" || !-e $log_file) {
    print "\n创建一个示例日志文件用于测试...\n";
    open(my $test_fh, '>', 'test.log') or die "无法创建测试日志文件: $!";
    print $test_fh "2023-01-01 10:00:00 INFO Application started\n";
    print $test_fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
    print $test_fh "2023-01-01 10:02:00 WARNING Low disk space\n";
    print $test_fh "2023-01-01 10:03:00 ERROR Failed to process request\n";
    print $test_fh "2023-01-01 10:04:00 INFO User login successful\n";
    print $test_fh "2023-01-01 10:05:00 FAIL Authentication error\n";
    close($test_fh);
    print "示例日志文件 'test.log' 已创建\n";
}