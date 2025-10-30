#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || "error_stats.txt";

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 初始化计数器
my %error_counts = ();
my $total_lines = 0;
my $error_lines = 0;

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp $line;
    $total_lines++;
    
    # 查找包含错误关键词的行
    if ($line =~ /\b(ERROR|FATAL|CRITICAL)\b/i) {
        $error_lines++;
        
        # 提取错误类型并计数
        if ($line =~ /\b(ERROR|FATAL|CRITICAL)\b/i) {
            my $error_type = uc($1);
            $error_counts{$error_type}++;
        }
    }
}

close($fh);

# 统计其他错误模式
open($fh, '<', $log_file) or die "无法重新打开日志文件 '$log_file': $!";
while (my $line = <$fh>) {
    chomp $line;
    
    # 检查包含"failed"的行（不区分大小写）
    if ($line =~ /\bfailed\b/i) {
        $error_counts{'FAILED'}++;
        $error_lines++;
    }
    
    # 检查包含"exception"的行
    if ($line =~ /\bexception\b/i) {
        $error_counts{'EXCEPTION'}++;
        $error_lines++;
    }
    
    # 检查包含"warning"的行（虽然不是错误，但可能相关）
    if ($line =~ /\bwarning\b/i && $line !~ /\b(ERROR|FATAL|CRITICAL)\b/i) {
        $error_counts{'WARNING'}++;
    }
}
close($fh);

# 输出结果
print "日志分析结果:\n";
print "总行数: $total_lines\n";
print "错误行数: $error_lines\n";
print "\n错误类型统计:\n";
print "-" x 30 . "\n";

open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "日志分析结果:\n";
print $out_fh "日志文件: $log_file\n";
print $out_fh "总行数: $total_lines\n";
print $out_fh "错误行数: $error_lines\n";
print $out_fh "\n错误类型统计:\n";
print $out_fh "-" x 30 . "\n";

for my $error_type (sort keys %error_counts) {
    my $count = $error_counts{$error_type};
    printf "%-15s: %d\n", $error_type, $count;
    printf $out_fh "%-15s: %d\n", $error_type, $count;
}

close($out_fh);

print "\n结果已保存到: $output_file\n";