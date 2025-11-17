#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 16;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_filename = '';
    for (1..$length) {
        $random_filename .= $chars[rand @chars];
    }
    return $random_filename . '.pl';
}

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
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
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Log file '$log_file' does not exist.\n";
    exit 1;
}

# Count errors in the log file
my ($error_count, $error_lines) = count_errors($log_file);

# Generate random filename for output
my $output_file = generate_random_filename();

print "Found $error_count error(s) in '$log_file'\n";
print "Results will be saved to '$output_file'\n";

# Write results to the randomly named Perl file
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log analysis results\n";
print $out_fh "# Generated from log file: $log_file\n";
print $out_fh "# Total errors found: $error_count\n\n";

print $out_fh "# Error lines found:\n";
foreach my $line (@$error_lines) {
    print $out_fh "# $line\n";
}

print $out_fh "\n# Summary statistics\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \@errors = (\n";
foreach my $line (@$error_lines) {
    print $out_fh "    q{$line},\n";
}
print $out_fh ");\n\n";
print $out_fh "print \"Total errors found: \$total_errors\\n\";\n";
print $out_fh "print \"Log file: $log_file\\n\";\n";
print $out_fh "\n";

close($out_fh);

print "Results saved to '$output_file'\n";