#!/usr/bin/env perl

use strict; use warnings;

my @set = ('0' ..'9', 'A' .. 'Z', 'a' .. 'z');
my @wordLength = (5 .. 12);
my @words = (12 .. 20); 

# number of 'sentences'
# 
for  ( my $i = 0; $i < 4; $i++ ) {
	for (my $c=1; $c<=10_000; $c++) {
		# number of words in sentence
		for (my $s = 0; $s < 10; $s++) {
			my $len = $words[rand @words];
			my $word = join '' => map $set[rand @set], 1 .. $len; 
			print "$word ";
		}
		print "\n";
	}

	print "some junk appears before the target word\n";
}

