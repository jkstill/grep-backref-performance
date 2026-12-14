#!/usr/bin/env perl

use strict;
use warnings;

# Usage: pgrep.pl [--color=auto|always|never] word1 word2 ... file

my $color_mode = 'auto';
my @words;
my $file;

for my $arg (@ARGV) {
    if ($arg =~ /^--color=(.+)$/) {
        $color_mode = $1;
    } elsif (!defined $file && @words && -f $arg) {
        $file = $arg;
    } else {
        push @words, $arg;
    }
}

# Last word might be the file if not yet assigned
if (!defined $file && @words && -f $words[-1]) {
    $file = pop @words;
}

die "Usage: $0 [--color=auto|always|never] word1 [word2 ...] file\n"
    unless @words && defined $file;

my $use_color = ($color_mode eq 'always')
    || ($color_mode eq 'auto' && -t STDOUT);

my $color = "\e[0;30;42m";
my $reset = "\e[0m";

open my $fh, '<', $file or die "Cannot open $file: $!\n";

while (<$fh>) {
    my $lower = lc $_;
    next if grep { $lower !~ /\b$_\b/ } @words;

    if ($use_color) {
        my $pat = join '|', map { qr/\b$_\b/i } @words;
        s/($pat)/$color$1$reset/gi;
    }
    print;
}

close $fh;

