#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;

# Example text containing email addresses
my $text = 'Contact us at support@example.com or sales@company.org. You can also reach john.doe+newsletter@gmail.com for more information. Invalid emails like @invalid.com or user@.com won\'t match.';

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

print "Found " . scalar(@emails) . " email addresses:\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# You can also use this script to process input from a file or STDIN
print "\nTo process a file, run: perl $0 <filename>\n";

# If a filename is provided as an argument, process that file
if (@ARGV) {
    my $filename = $ARGV[0];
    open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";
    my $content = do { local $/; <$fh> };
    close($fh);
    
    my @file_emails = $content =~ /$email_regex/g;
    print "\nEmails found in $filename:\n";
    foreach my $email (@file_emails) {
        print "- $email\n";
    }
}