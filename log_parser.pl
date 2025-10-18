#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Perl脚本：解析日志文件统计错误次数，并保存到随机命名的.pl文件中

sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my %error_count = ();
    my $total_lines = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # 查找包含错误关键词的行
        if ($line =~ /(error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL)/i) {
            # 提取错误类型
            my ($error_type) = $line =~ /(error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL)/i;
            $error_type = lc($error_type);
            
            # 统计错误次数
            $error_count{$error_type}++;
        }
    }
    
    close($fh);
    
    # 创建随机命名的输出文件
    my $output_file = generate_random_filename();
    
    # 将统计结果写入随机命名的.pl文件
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# 错误统计结果\n";
    print $out_fh "# 来源日志文件: $log_file\n";
    print $out_fh "# 总行数: $total_lines\n";
    print $out_fh "\n";
    print $out_fh "# 错误统计:\n";
    
    if (%error_count) {
        for my $error_type (sort keys %error_count) {
            print $out_fh "# $error_type: $error_count{$error_type} 次\n";
        }
    } else {
        print $out_fh "# 未发现错误\n";
    }
    
    print $out_fh "\n";
    print $out_fh "# 错误统计哈希表\n";
    print $out_fh "my \%error_stats = (\n";
    for my $error_type (sort keys %error_count) {
        print $out_fh "    '$error_type' => $error_count{$error_type},\n";
    }
    print $out_fh ");\n\n";
    print $out_fh "# 总错误数\n";
    my $total_errors = 0;
    for my $count (values %error_count) {
        $total_errors += $count;
    }
    print $out_fh "my \$total_errors = $total_errors;\n\n";
    print $out_fh "print \"错误统计完成\\n\";\n";
    print $out_fh "print \"总错误数: \$total_errors\\n\";\n";
    print $out_fh "for my \$type (sort keys \%error_stats) {\n";
    print $out_fh "    print \"\$type: \$error_stats{\$type} 次\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "错误统计完成!\n";
    print "结果已保存到: $output_file\n";
    print "总行数: $total_lines\n";
    print "错误类型统计:\n";
    if (%error_count) {
        for my $error_type (sort keys %error_count) {
            print "  $error_type: $error_count{$error_type} 次\n";
        }
    } else {
        print "  未发现错误\n";
    }
    print "总错误数: $total_errors\n";
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_file($log_file);