#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach admin\@test.net";

# Regular expression to find email addresses
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(\.[\w\-]+)/g;

# To capture full emails, we need to modify the regex to not use capturing groups
# or use non-capturing groups
my @full_emails = $text =~ /[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)/g;

# Print found email addresses
print "Found emails (partial due to capturing group): @emails\n";
print "Found full emails: @full_emails\n";

# Print each full email on a separate line
foreach my $email (@full_emails) {
    print "Email: $email\n";
}