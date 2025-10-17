#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /var/log/system.log\n";
    print "例如: $0 /var/log/system.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|ERROR|Error|failed|Failed|FAILED|exception|Exception|EXCEPTION|critical|Critical|CRITICAL';

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 统计错误
my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

print "在文件 '$log_file' 中找到 $error_count 个匹配的错误行\n";

# 生成随机文件名
my $random_filename = generate_random_filename();
print "将结果保存到随机命名的文件: $random_filename\n";

# 创建包含统计结果的Perl脚本
open(my $out_fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 日志分析结果\n";
print $out_fh "# 源日志文件: $log_file\n";
print $out_fh "# 错误模式: $error_pattern\n";
print $out_fh "# 错误总数: $error_count\n\n";

print $out_fh "# 错误详情:\n";
print $out_fh "my \@errors = (\n";
foreach my $error_line (@error_lines) {
    # 转义引号和反斜杠
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# 打印错误统计\n";
print $out_fh "print \"日志文件 '$log_file' 中的错误总数: \" . (\@errors) . \"\\n\";\n";
print $out_fh "print \"错误详情:\\n\";\n";
print $out_fh "foreach my \$error (\@errors) {\n";
print $out_fh "    print \"  \$error\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "结果已保存到文件: $random_filename\n";