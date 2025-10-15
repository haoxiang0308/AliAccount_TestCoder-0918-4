#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_pattern = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Text to search for emails
my $sample_text = 'For business inquiries, contact business@company.com or marketing@division.co.uk. You can also reach out to admin@site.org. These are not valid: @invalid.com, user@, user@domain, user.name@domain.';

print "Searching for email addresses in the text...\n\n";

# Find all email addresses
my @found_emails = $sample_text =~ /($email_pattern)/g;

print "Found " . scalar(@found_emails) . " email addresses:\n";
foreach my $email (@found_emails) {
    print "  -> $email\n";
}

print "\nRegular expression used: $email_pattern\n";