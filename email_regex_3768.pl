#!/usr/bin/perl
use strict;
use warnings;

# Function to find email addresses in text using regex
sub find_emails {
    my ($text) = @_;
    # Regex to match email addresses
    my @emails = $text =~ /[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)/g;
    return @emails;
}

# Example usage
my $sample_text = 'Please contact john.doe@example.com or support@company.org for assistance. You can also reach admin@test.net';
my @found_emails = find_emails($sample_text);

print "Found emails in the text:\n";
foreach my $email (@found_emails) {
    print "- $email\n";
}

# Read from STDIN if provided
if (@ARGV && $ARGV[0] eq "--stdin") {
    my $input = do { local $/; <> };
    @found_emails = find_emails($input);
    print "\nEmails found in input:\n";
    foreach my $email (@found_emails) {
        print "- $email\n";
    }
}
