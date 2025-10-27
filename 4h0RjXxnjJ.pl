#!/usr/bin/perl
use strict;
use warnings;

# Log Analysis Results
# Generated from log file: /workspace/sample.log

my $total_errors = 5;
my @error_entries = (
    "ERROR 2023-01-01 10:01:00 Connection failed",
    "ERROR 2023-01-01 10:03:00 Database timeout",
    "ERROR 2023-01-01 10:05:00 Invalid credentials",
    "ERROR 2023-01-01 10:07:00 Network error",
    "ERROR 2023-01-01 10:09:00 Authentication failed",
);

print "Log Analysis Summary\n";
print "=================\n";
print "Total errors found: $total_errors\n";
print "Log file: /workspace/sample.log\n";
print "\nError entries:\n";
foreach my $error (@error_entries) {
    print "$error\n";
}
