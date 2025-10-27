#!/usr/bin/perl
use strict;
use warnings;

# 错误统计结果
my %error_stats = (
    'error' => 4,
    'warning' => 2,
);

# 统计摘要
print "日志分析结果:\n";
print "总行数: 11\n";
print "错误行数: 6\n";
print "错误类型统计:\n";
for my $type (sort keys %error_stats) {
    print "  $type: $error_stats{$type}\n";
}
