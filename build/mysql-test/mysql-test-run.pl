#!/usr/bin/perl
# Call mtr in out-of-source build
$ENV{MTR_BINDIR} = '/home/dingr/program/mysql-server-auto-explain-trunk/build';
chdir('/home/dingr/program/mysql-server-auto-explain-trunk/mysql-test');
exit(system($^X, '/home/dingr/program/mysql-server-auto-explain-trunk/mysql-test/mysql-test-run.pl', @ARGV) >> 8);
