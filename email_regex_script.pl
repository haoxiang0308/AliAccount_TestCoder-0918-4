#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing emails
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach admin\@test.net";

# Regular expression to find emails
my @emails = $text =~ /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g;

print "Found emails: \n";
foreach my $email (@emails) {
    print "$email\n";
}

# Save found emails to a file with random name
my $random_name = "email_output_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $random_name) or die "Could not open file '$random_name' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);
print "\nEmails saved to file: $random_name\n";