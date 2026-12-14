
Test data for the slow regex issue when using 'grep -P' on Red Hat derived systems.

The regular expression used allows searching a string for the words shown without regard to the order in which they appear. The regular expression is:

``` text
(?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)
```

On Red Hat derived systems, the regular expression takes a long time to execute. 

On Ubuntu and Linux Mint, the regular expression executes quickly.

I first tested on Linux Mint, and then on Ubuntu as that is the base distro for Linux Mint.


## Test data

`./gen-test-data.pl > test.dat'

## grep test

### Linux Mint 21 (VM and on Celeron Physical machine) and Ubuntu 20.04 LTS

``` text
$  time grep -i -P '(?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)' test.dat
some junk appears before the target word
some junk appears before the target word
some junk appears before the target word
some junk appears before the target word

real    0m0.044s
user    0m0.022s
sys     0m0.022s
```

### Oracle Linux 8.4, 8.9 and 9.4, Fedora 35


```text
$  time grep -i -P '(?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)' test.dat
some junk appears before the target word
some junk appears before the target word
some junk appears before the target word
some junk appears before the target word

real    0m2.556s
user    0m2.544s
sys     0m0.002s

```

### Build Ubuntu grep on Linux 8

grep 3.11 Ubuntu source found here:

https://launchpad.net/ubuntu/+source/grep/3.11-4build1

```text
$ tar xvfJ grep_3.11.orig.tar.xz
$ cd grep-3.11
$ ./configure --prefix=/usr/local/bin
$ make
```

Now test it - so much slower...


```text
$  time $HOME/build/ubuntu/grep-3.11/src/grep -i -P '(?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)' test.dat
some junk appears before the target word
some junk appears before the target word
some junk appears before the target word
some junk appears before the target word

real	0m15.972s
user	0m15.824s
sys	0m0.045s
```

I also tested by building Ubuntu grep 3.7, which runs the same test in ~3 seconds.

The Ubuntu page has this text:

```text
 'grep' is a utility to search for text in files; it can be used from the
 command line or in scripts. Even if you don't want to use it, other packages
 on your system probably will.
 .
 The GNU family of grep utilities may be the "fastest grep in the west".
 GNU grep is based on a fast lazy-state deterministic matcher (about
 twice as fast as stock Unix egrep) hybridized with a Boyer-Moore-Gosper
 search for a fixed string that eliminates impossible text from being
 considered by the full regexp matcher without necessarily having to
 look at every character. The result is typically many times faster
 than Unix grep or egrep. (Regular expressions containing backreferencing
 will run more slowly, however.)

```

But, the gnu grep built in to the Ubuntu and Linux Mint servers I have tried is just blazing fast with backreferencing.


### Build Ubunt grep on Linux Mint 21

Now I built grep 3.7 on Linux Mint 21 using the same commands as on Oracle Linux 8, and it is also very fast.

```text
$ ./configure --prefix=/usr/local/bin
$ make

$ time $HOME/build/ubuntu/grep-3.7/src/grep  -i -P  '(?=.*(:|\b)target\b)(?=.*(:|\b)\b)' test.dat
some junk appears before the target word
some junk appears before the target word
some junk appears before the target word
some junk appears before the target word

real	0m0.045s
user	0m0.044s
sys	0m0.000s
```

Both systems have the same version of pcre2: 

```text
$  pcre2grep --version
pcre2grep version 10.44 2024-06-07
```

### Build Gnu grep on Linux Mint 21

Next I retrieved the standard gnu grep 3.7 from Gnu, and built it on Linux Mint 21. It is also very fast.

source: http://mirror.keystealth.org/gnu/grep/grep-3.7.tar.xz


```text
$ cd grep-3.7
$ ./configure --prefix=/usr/local/bin
$ make

$  time $HOME/build/gnu/grep-3.7/src/grep  -i -P  '(?=.*(:|\b)target\b)(?=.*(:|\b)\b)' test.dat
some junk appears before the target word
some junk appears before the target word
some junk appears before the target word
some junk appears before the target word

real	0m0.045s
user	0m0.044s
sys	0m0.000s
```

### pcre on Oracle Linux 8

I downloaded and installed to /usr/local/lib the latest version of pcre, and built grep again.

```text
$ wget https://ftp.exim.org/pub/pcre/pcre-8.45.zip
$ unzip pcre-8.45.zip
$ cd pcre-8.45
$ ./configure --libdir=/usr/local/lib
$ make
$ sudo make install
$ cd ../grep-3.7
$ ./configure --prefix=/usr/local/bin
$  export LD_LIBRARY_PATH=/usr/local/lib:/lib64:/usr/lib64:/usr/lib
$ make
$   ldd src/grep
	linux-vdso.so.1 (0x00007ffe5d33a000)
	libpcre.so.1 => /usr/local/lib/libpcre.so.1 (0x00007f88e0b4c000)
	libc.so.6 => /lib64/libc.so.6 (0x00007f88e0776000)
	/lib64/ld-linux-x86-64.so.2 (0x00007f88e0d6a000)

```

This grep is still slow.

On Linux Mint, the library used is libpcre.so.3:

```text
$  ldd src/grep
	linux-vdso.so.1 (0x00007fffce9a6000)
	libpcre.so.3 => /lib/x86_64-linux-gnu/libpcre.so.3 (0x00007f4eb77c8000)
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f4eb75a0000)
	/lib64/ld-linux-x86-64.so.2 (0x00007f4eb787b000)
```

I have been unable to get this version from source.

That may be the difference required.

## run the debian patches for grep

```text
$ dnf install cdbs
$ dnf install dh-autoreconf
$ tar xvfz grep_3.7.orig.tar.gz$
$ cd grep-3.7
$ tar xvfz grep_3.7-2.debian.tar.xz
$ debian/rules configure/grep
$ debian/rules binary-fixup/grep
$ make
```

The grep produced is no different than the grep built the standard way.

## libpcre.so.3

### UPDATE

May have found the source for libpcre.so.3:

[libpcre source](https://sources.debian.org/src/libpcre%2B%2B/0.9.5-6.1/)

Check this page, may be helpful for building the library.

[Conversion of Debian "source package" for use on GitHub](https://unix.stackexchange.com/questions/699798/conversion-of-debian-source-package-for-use-on-github)

I could not find source for libpcre.so.3, but I did find a binary package for Ubuntu 20.04 LTS. I installed it on Oracle Linux 8.4, and it did not help.

The source is created for debian, and I spent considerable time searching for this, but could not find it.

```text

## Conclusion

There is something about Ubuntu that makes the pcre2 regex engine run very fast. I have not yet figured out what that is.


