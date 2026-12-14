#!/usr/bin/env perl
#
use strict;
use warnings;

# (?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)
my $file = 'test.dat';

open my $fh, '<', $file or die "Can't open $file: $!";

while (my $line = <$fh>) {
	if ($line =~ /(?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)/i) {
		  print $line;
	 }
}


