#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more info. You can also reach admin\@test.net";

# Use regex to find all email addresses
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(\.[\w\-]+)/g;

print "Found emails: @emails\n";

# More accurate regex to capture full email addresses
my @full_emails = $text =~ /[\w\.\-]+@[\w\-]+(\.[\w\-]+)/g;

# Print the found email addresses
foreach my $email (@full_emails) {
    print "Found email: $email\n";
}

# The issue is that the parentheses are creating a capture group that only returns the captured part
# Let's fix this by using a non-capturing group for the domain extension part:
my @correct_emails = $text =~ /[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)/g;

print "Correctly found emails:\n";
foreach my $email (@correct_emails) {
    print "Email: $email\n";
}