FROM ubuntu:14.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    bison build-essential chrpath cifs-utils cmake \
    coreutils curl desktop-file-utils diffstat docbook-utils doxygen \
    fakeroot flex g++ gawk gcc git-core gitk graphviz help2man \
    libgmp3-dev libmpfr-dev libreadline6-dev libtool libxml2-dev \
    libxml-libxml-perl make m4 ninja-build python-pip python-jinja2 \
    python-pysqlite2 quilt samba scons sed subversion texi2html texinfo \
    unzip wget libsdl-dev socat locales \
 && locale-gen en_US.UTF-8

ENV LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

# Yocto/bitbake refuses to run as root, so use a normal user.
# Match the UID to your host user so the output files aren't owned by root.
ARG UID=1000
RUN useradd -m -u ${UID} builder
USER builder
WORKDIR /work
