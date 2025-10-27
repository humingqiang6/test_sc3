#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [output_file]\n";
    print "If output file is not specified, a random name will be generated.\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    # Look for lines containing 'ERROR' (case insensitive)
    if ($line =~ /ERROR/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

print "Total errors found: $error_count\n";

# Print all error lines
if (@error_lines) {
    print "\nError entries:\n";
    foreach my $error_line (@error_lines) {
        print "$error_line\n";
    }
} else {
    print "No errors found in the log file.\n";
}

# Determine output filename
my $output_file;
if (@ARGV >= 2) {
    $output_file = $ARGV[1];
} else {
    $output_file = generate_random_filename();
    print "\nGenerating random output filename: $output_file\n";
}

# Write the statistics to the output file
open(my $out_fh, '>', $output_file) or die "Could not create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \@error_entries = (\n";

foreach my $error_line (@error_lines) {
    print $out_fh "    \"" . escape_string($error_line) . "\",\n";
}

print $out_fh ");\n\n";
print $out_fh "print \"Log Analysis Summary\\n\";\n";
print $out_fh "print \"=================\\n\";\n";
print $out_fh "print \"Total errors found: \$total_errors\\n\";\n";
print $out_fh "print \"Log file: $log_file\\n\";\n";
print $out_fh "print \"\\nError entries:\\n\";\n";
print $out_fh "foreach my \$error (\@error_entries) {\n";
print $out_fh "    print \"\$error\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\nResults saved to: $output_file\n";

# Helper function to escape special characters in strings
sub escape_string {
    my $str = shift;
    $str =~ s/\\/\\\\/g;  # Escape backslashes
    $str =~ s/"/\\"/g;    # Escape double quotes
    return $str;
}