#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Sample text - in a real scenario, you might read from a file or STDIN
my $text = "Perl is a powerful scripting language. Perl is widely used for text processing and system administration. Many developers love Perl for its flexibility.";

# Create a hash to store word counts
my %word_count;

# Convert text to lowercase and split into words
# Using regex to extract words (alphanumeric characters)
$text = lc($text);
my @words = split(/\s+/, $text);

foreach my $word (@words) {
    # Remove punctuation around words
    $word =~ s/[^a-z0-9]//g;
    # Skip empty strings
    next if $word eq '';
    $word_count{$word}++;
}

# Create a temporary file with a random name
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Results saved to: $filename\n";

# Write the word counts to the file
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Word counting completed. Results saved in $filename\n";