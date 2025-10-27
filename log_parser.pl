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

# 主程序
sub main {
    # 检查命令行参数
    if (@ARGV < 1) {
        print "用法: $0 <日志文件路径>\n";
        exit 1;
    }

    my $log_file = $ARGV[0];
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        exit 1;
    }

    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

    # 统计错误次数
    my %error_count;
    my $total_lines = 0;
    my $error_lines = 0;

    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;

        # 查找包含错误关键词的行
        if ($line =~ /error|Error|ERROR|failed|Failed|FAILED|exception|Exception|EXCEPTION|warning|Warning|WARNING/i) {
            $error_lines++;
            
            # 提取错误类型并计数
            if ($line =~ /(error|Error|ERROR|failed|Failed|FAILED|exception|Exception|EXCEPTION|warning|Warning|WARNING)/i) {
                my $error_type = lc($1);
                $error_count{$error_type}++;
            }
        }
    }

    close($fh);

    # 生成随机文件名
    my $output_file = generate_random_filename();
    
    # 创建输出脚本
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# 错误统计结果\n";
    print $out_fh "my \%error_stats = (\n";
    
    for my $error_type (sort keys %error_count) {
        print $out_fh "    '$error_type' => $error_count{$error_type},\n";
    }
    
    print $out_fh ");\n\n";
    
    print $out_fh "# 统计摘要\n";
    print $out_fh "print \"日志分析结果:\\n\";\n";
    print $out_fh "print \"总行数: $total_lines\\n\";\n";
    print $out_fh "print \"错误行数: $error_lines\\n\";\n";
    print $out_fh "print \"错误类型统计:\\n\";\n";
    print $out_fh "for my \$type (sort keys \%error_stats) {\n";
    print $out_fh "    print \"  \$type: \$error_stats{\$type}\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "日志分析完成！\n";
    print "错误统计已保存到: $output_file\n";
    print "总行数: $total_lines\n";
    print "错误行数: $error_lines\n";
    print "检测到的错误类型:\n";
    
    for my $error_type (sort keys %error_count) {
        print "  $error_type: $error_count{$error_type}\n";
    }
}

# 运行主程序
main();