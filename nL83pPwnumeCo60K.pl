#!/usr/bin/perl
# Log analysis results
# Generated from log file: /workspace/sample.log
# Total errors found: 5

# Error lines found:
# 2023-01-01 10:00:05 ERROR Database connection failed
# 2023-01-01 10:00:15 ERROR Invalid credentials
# 2023-01-01 10:00:20 ERROR Database connection failed
# 2023-01-01 10:00:30 ERROR File not found
# 2023-01-01 10:00:35 ERROR Database connection failed

# Summary statistics
my $total_errors = 5;
my @errors = (
    q{2023-01-01 10:00:05 ERROR Database connection failed},
    q{2023-01-01 10:00:15 ERROR Invalid credentials},
    q{2023-01-01 10:00:20 ERROR Database connection failed},
    q{2023-01-01 10:00:30 ERROR File not found},
    q{2023-01-01 10:00:35 ERROR Database connection failed},
);

print "Total errors found: $total_errors\n";
print "Log file: /workspace/sample.log\n";

