#!/usr/bin/perl
use strict;
use warnings;

# Check for input file argument
if (@ARGV != 1) {
    die "Usage: $0 <filename>\n";
}

my $filename = $ARGV[0];

# Open the file
open(my $fh, '<', $filename) or die "Cannot open '$filename': $!\n";

# Hash to store word frequencies
my %freq;

# Read file line by line
while (my $line = <$fh>) {
    # Extract words (alphanumeric sequences, case-insensitive)
    while ($line =~ /\b(\w+)\b/g) {
        my $word = lc($1);
        $freq{$word}++;
    }
}

close($fh);

# Sort words alphabetically and print with counts
print "Word Frequency Counts:\n";
print "----------------------\n";
for my $word (sort keys %freq) {
    print "$word: $freq{$word}\n";
}
