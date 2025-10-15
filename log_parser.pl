#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 解析日志并统计错误
sub parse_log_and_count_errors {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        die "日志文件 $log_file 不存在!\n";
    }
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 $log_file: $!";
    
    my %error_count;
    my $total_errors = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # 查找包含错误的行（例如包含 "ERROR", "Error", "error", "FATAL", "CRITICAL" 等关键词）
        if ($line =~ /(ERROR|Error|error|FATAL|CRITICAL|WARNING|Warning|warning)/i) {
            $total_errors++;
            
            # 提取错误类型
            my ($error_type) = $line =~ /(ERROR|Error|error|FATAL|CRITICAL|WARNING|Warning|warning)/i;
            $error_type = uc($error_type); # 统一为大写
            
            $error_count{$error_type}++;
        }
    }
    
    close($fh);
    
    return (\%error_count, $total_errors);
}

# 保存结果到随机命名的文件
sub save_results {
    my ($error_counts, $total_errors, $output_file) = @_;
    
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 $output_file: $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# 错误统计结果\n";
    print $out_fh "# 总错误数: $total_errors\n\n";
    
    print $out_fh "my \%error_stats = (\n";
    for my $error_type (sort keys %$error_counts) {
        print $out_fh "    '$error_type' => $error_counts->{$error_type},\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# 打印统计结果\n";
    print $out_fh "print \"错误统计结果:\\n\";\n";
    print $out_fh "for my \$type (sort keys \%error_stats) {\n";
    print $out_fh "    print \"\$type: \$error_stats{\$type}\\n\";\n";
    print $out_fh "}\n";
    print $out_fh "print \"总计错误数: $total_errors\\n\";\n";
    
    close($out_fh);
    
    print "结果已保存到: $output_file\n";
}

# 主程序
sub main {
    # 检查命令行参数
    if (@ARGV != 1) {
        print "用法: $0 <日志文件路径>\n";
        print "示例: $0 /path/to/logfile.log\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    
    print "正在解析日志文件: $log_file\n";
    
    # 解析日志并统计错误
    my ($error_counts, $total_errors) = parse_log_and_count_errors($log_file);
    
    # 生成随机文件名
    my $output_file = generate_random_filename();
    
    # 保存结果
    save_results($error_counts, $total_errors, $output_file);
    
    # 显示结果
    print "\n错误统计:\n";
    for my $error_type (sort keys %$error_counts) {
        print "$error_type: $error_counts->{$error_type}\n";
    }
    print "总计错误数: $total_errors\n";
}

# 运行主程序
main();