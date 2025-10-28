#!/usr/bin/perl
use strict;
use warnings;

# Check if filename is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open file for reading
open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!";

# Hash to store word frequencies
my %word_count;

# Read file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and split into words
    $line = lc($line);
    # Extract words (sequences of letters and numbers)
    while ($line =~ /(\w+)/g) {
        my $word = $1;
        $word_count{$word}++;
    }
}

# Close file
close($fh);

# Sort words by frequency (descending) and then alphabetically
my @sorted_words = sort {
    $word_count{$b} <=> $word_count{$a} || $a cmp $b
} keys %word_count;

# Print results
print "Word frequencies in '$filename':\n";
print "-----------------------------\n";
foreach my $word (@sorted_words) {
    printf "%-20s : %d\n", $word, $word_count{$word};
}

print "\nTotal unique words: " . scalar(keys %word_count) . "\n";
print "Total words: " . (sum(values %word_count)) . "\n";

# Helper function to calculate sum
sub sum {
    my $total = 0;
    $total += $_ for @_;
    return $total;
}