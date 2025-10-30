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

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /ERROR/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Count errors
my ($error_count, $error_lines_ref) = count_errors($log_file);

# Generate random filename for output
my $output_file = generate_random_filename();

# Write results to the random-named Perl file
open(my $out_fh, '>', $output_file) or die "Could not create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Error analysis results for: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";
print $out_fh "# Total errors found: $error_count\n\n";
print $out_fh "# Error entries:\n";

foreach my $error_line (@$error_lines_ref) {
    print $out_fh "# $error_line\n";
}

print $out_fh "\n# Summary data\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \@errors = (\n";
foreach my $error_line (@$error_lines_ref) {
    print $out_fh "    q{$error_line},\n";
}
print $out_fh ");\n\n";
print $out_fh "# Print summary\n";
print $out_fh "print \"Total errors: \$total_errors\\n\";\n";
print $out_fh "print \"Log file: $log_file\\n\";\n";

close($out_fh);

print "Log analysis complete!\n";
print "Found $error_count error(s) in '$log_file'\n";
print "Results saved to: $output_file\n";