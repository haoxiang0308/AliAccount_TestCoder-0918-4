#!/usr/bin/perl
# Error analysis results for: /workspace/app.log
# Generated on: Thu Oct 30 05:55:13 2025

# Total errors found: 5

# Error entries:
# 2023-06-16 08:15:03 ERROR Failed to load module 'auth'
# 2023-06-16 08:15:05 ERROR Database connection timeout
# 2023-06-16 08:15:06 ERROR Authentication service unavailable
# 2023-06-16 08:15:08 ERROR Failed to connect to cache server
# 2023-06-16 08:15:10 ERROR Critical error: system unstable

# Summary data
my $total_errors = 5;
my @errors = (
    q{2023-06-16 08:15:03 ERROR Failed to load module 'auth'},
    q{2023-06-16 08:15:05 ERROR Database connection timeout},
    q{2023-06-16 08:15:06 ERROR Authentication service unavailable},
    q{2023-06-16 08:15:08 ERROR Failed to connect to cache server},
    q{2023-06-16 08:15:10 ERROR Critical error: system unstable},
);

# Print summary
print "Total errors: $total_errors\n";
print "Log file: /workspace/app.log\n";
