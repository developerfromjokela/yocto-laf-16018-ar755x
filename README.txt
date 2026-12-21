You have to use a 64-bit Ubuntu 14.04 build machine. The compilation process uses in the order of 40 GB of disk. In order to build this, you need to have the dependencies installed:

# sudo apt-get install bison build-essential chrpath cifs-utils cmake \
coreutils curl desktop-file-utils diffstat docbook-utils doxygen \
fakeroot flex g++ gawk gcc git-core gitk graphviz help2man \
libgmp3-dev libmpfr-dev libreadline6-dev libtool libxml2-dev \
libxml-libxml-perl make m4 ninja-build python-pip python-jinja2 \
python-pysqlite2 quilt samba scons sed subversion texi2html texinfo \
unzip wget ninja-build libsdl-dev socat

Then, just call the makefile like this:
# make clean
# make kai-others (or make kai-nam). 
Note: "make kai-nam" will configure the system for North America and "make kai-others" will configure the system for the rest of the world.

The build images can find in the following folders:
build_bin/tmp/deploy/images/kai-nam
build_bin/tmp/deploy/images/kai-others
