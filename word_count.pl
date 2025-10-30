#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Sample text to count words in
my $text = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras e repetições de palavras. As palavras são contadas usando um hash em Perl.";

# Create a hash to store word counts
my %word_count;

# Split the text into words and count them
foreach my $word (split /\s+/, $text) {
    # Remove punctuation and convert to lowercase for consistent counting
    $word =~ s/[^\w]//g;
    next if $word eq '';  # Skip empty strings
    
    $word_count{$word}++;
}

# Create a temporary file with a random name
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Saving word counts to file: $filename\n";

# Write the word counts to the file
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close $fh;

print "Word counting completed and saved to $filename\n";