#!/usr/bin/perl
use strict;
use warnings;

# Regular expression for matching email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Example text to search for emails
my $text = 'Contact us at support@example.com or sales@company.org for more information. Also reach out to admin@test.net if needed.';

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

# Generate a random filename
my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
my $random_filename = 'email_output_';
$random_filename .= $chars[rand @chars] for 1..10;
$random_filename .= '.txt';

# Save found emails to the file
if (@emails) {
    open my $fh, '>', $random_filename or die "Could not open file '$random_filename': $!";
    print $fh "Found emails:\n";
    foreach my $email (@emails) {
        print $fh "$email\n";
    }
    close $fh;
    print "Found emails saved to file: $random_filename\n";
} else {
    open my $fh, '>', $random_filename or die "Could not open file '$random_filename': $!";
    print $fh "No emails found.\n";
    close $fh;
    print "No emails found. Status saved to file: $random_filename\n";
}