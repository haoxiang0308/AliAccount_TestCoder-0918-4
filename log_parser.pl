#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist!\n";
    exit 1;
}

# Initialize error counter
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # Check for different types of error indicators
    if ($line =~ /error|Error|ERROR/i) {
        $error_count++;
        push @error_lines, $line;
    } 
    elsif ($line =~ /warning|Warning|WARNING/i) {
        $warning_count++;
    }
    elsif ($line =~ /critical|Critical|CRITICAL|fatal|Fatal|FATAL/i) {
        $critical_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Print the results to console
print "Log file analysis results:\n";
print "==========================\n";
print "Total Errors found: $error_count\n";
print "Total Warnings found: $warning_count\n";
print "Total Critical/Fatal issues found: $critical_count\n";
print "\n";

# Generate a random filename for the output script
my $output_filename = generate_random_filename();

# Write the results to a new Perl script with random name
open(my $out_fh, '>', $output_filename) or die "Could not create output file '$output_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Log analysis results generated from: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";

print $out_fh "# Error statistics\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$critical_count = $critical_count;\n\n";

print $out_fh "# Total error count\n";
print $out_fh "my \$total_errors = \$error_count + \$critical_count;\n\n";

print $out_fh "# Print results\n";
print $out_fh "print \"Log file analysis results:\\n\";\n";
print $out_fh "print \"==========================\\n\";\n";
print $out_fh "print \"Total Errors found: \$error_count\\n\";\n";
print $out_fh "print \"Total Warnings found: \$warning_count\\n\";\n";
print $out_fh "print \"Total Critical/Fatal issues found: \$critical_count\\n\";\n";
print $out_fh "print \"\\n\";\n";
print $out_fh "print \"Total significant issues (Errors + Critical): \$total_errors\\n\";\n";

close($out_fh);

print "Results saved to: $output_filename\n";

# If user wants to see sample error lines (uncomment the following section)
# print "\nSample error lines found:\n";
# print "-------------------------\n";
# for my $error_line (@error_lines) {
#     print "$error_line\n";
# }