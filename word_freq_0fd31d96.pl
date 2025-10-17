#!/usr/bin/perl
use strict;
use warnings;

# Check if filename is provided
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Hash to store word frequencies
my %word_count;

# Open and read the file
open(my $fh, '<', $filename) or die "Could not open '$filename': $!";

while (my $line = <$fh>) {
    # Convert to lowercase and extract words (alphanumeric characters)
    $line = lc($line);
    while ($line =~ /(\w+)/g) {
        my $word = $1;
        $word_count{$word}++;
    }
}

close($fh);

# Print the word frequencies in descending order of frequency
print "Word frequencies in '$filename':\n";
for my $word (sort { $word_count{$b} <=> $word_count{$a} } keys %word_count) {
    print "$word: $word_count{$word}\n";
}