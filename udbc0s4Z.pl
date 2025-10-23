#!/usr/bin/perl
use strict;
use warnings;

# Log analysis results generated from: /workspace/test.log
# Generated on: Thu Oct 23 12:32:11 2025

# Error statistics
my $error_count = 3;
my $warning_count = 2;
my $critical_count = 1;

# Total error count
my $total_errors = $error_count + $critical_count;

# Print results
print "Log file analysis results:\n";
print "==========================\n";
print "Total Errors found: $error_count\n";
print "Total Warnings found: $warning_count\n";
print "Total Critical/Fatal issues found: $critical_count\n";
print "\n";
print "Total significant issues (Errors + Critical): $total_errors\n";
