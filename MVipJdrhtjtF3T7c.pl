#!/usr/bin/perl
# Log analysis results
# Generated from log file: /workspace/test_log.log
# Total errors found: 5

# Error lines found:
# 2023-05-15 08:30:05 ERROR Connection timeout
# 2023-05-15 08:30:15 ERROR Database error
# 2023-05-15 08:30:20 ERROR Connection timeout
# 2023-05-15 08:30:30 ERROR Permission denied
# 2023-05-15 08:30:40 ERROR Database error

# Summary statistics
my $total_errors = 5;
my @errors = (
    q{2023-05-15 08:30:05 ERROR Connection timeout},
    q{2023-05-15 08:30:15 ERROR Database error},
    q{2023-05-15 08:30:20 ERROR Connection timeout},
    q{2023-05-15 08:30:30 ERROR Permission denied},
    q{2023-05-15 08:30:40 ERROR Database error},
);

print "Total errors found: $total_errors\n";
print "Log file: /workspace/test_log.log\n";

