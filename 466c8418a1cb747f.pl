#!/usr/bin/perl

use strict;
use warnings;

# Sample text containing email addresses
my $text = "For inquiries, email info\@website.net or admin\@test.co.uk. You can also reach out to user+tag\@domain.org";

# Regular expression to match email addresses
my @emails = $text =~ /\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}

