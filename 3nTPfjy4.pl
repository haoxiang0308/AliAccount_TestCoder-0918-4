#!/usr/bin/perl
# Error analysis results for: /workspace/sample.log
# Generated on: Thu Oct 30 05:55:05 2025

# Total errors found: 5

# Error entries:
# 2023-06-15 10:30:26 ERROR Database connection failed
# 2023-06-15 10:30:28 ERROR Database connection failed again
# 2023-06-15 10:30:30 ERROR Invalid credentials
# 2023-06-15 10:30:32 ERROR File not found
# 2023-06-15 10:30:33 ERROR Permission denied

# Summary data
my $total_errors = 5;
my @errors = (
    q{2023-06-15 10:30:26 ERROR Database connection failed},
    q{2023-06-15 10:30:28 ERROR Database connection failed again},
    q{2023-06-15 10:30:30 ERROR Invalid credentials},
    q{2023-06-15 10:30:32 ERROR File not found},
    q{2023-06-15 10:30:33 ERROR Permission denied},
);

# Print summary
print "Total errors: $total_errors\n";
print "Log file: /workspace/sample.log\n";
