#!/usr/bin/perl
use strict;
use warnings;

# Regular expression for matching email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text containing email addresses
my $text = 'Contact us at support@example.com or sales@company.org for more information. Invalid emails: @invalid.com, user@, user@domain, user.name@domain.';

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found " . scalar(@emails) . " email addresses:\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# You can also use this script to process a file
# Uncomment the following lines to process a file instead of the hardcoded text
=begin comment
if (@ARGV != 1) {
    die "Usage: $0 <filename>\n";
}

my $filename = $ARGV[0];
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

my $content = do { local $/; <$fh> };
close $fh;

my @file_emails = $content =~ /($email_regex)/g;

print "Found " . scalar(@file_emails) . " email addresses in file '$filename':\n";
foreach my $email (@file_emails) {
    print "- $email\n";
}
=end comment