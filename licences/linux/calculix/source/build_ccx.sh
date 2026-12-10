#!/bin/sh
# Build CalculiX ccx 2.23 for the Linux install tree of PDT, in the build box.
#
#   build_ccx.sh <source folder> <work folder> <output folder> <jobs>
#
# <source folder> holds the pinned files of calculix/CalculiX-Windows (release/ccx.py): the
# upstream archives in src/downloads and the patches in src/x64/patches. The build follows
# CalculiX's README.INSTALL and the Linux Makefile of ccx 2.23. It has the features of the
# Windows ccx.exe: ARPACK and SPOOLES (single-thread SPOOLES), Fortran with OpenMP, and the
# C code's own POSIX threads.
#
# The output folder gets ccx, the GCC runtime libraries it loads that a plain Linux system
# does not have (from the build box: AlmaLinux 8), their licence texts, and versions.txt (the
# packages they came from). ccx finds the libraries beside itself (RPATH $ORIGIN).
set -eu

src=$(cd "$1" && pwd)
mkdir -p "$2" "$3"
work=$(cd "$2" && pwd)
out=$(cd "$3" && pwd)
jobs=$4
downloads=$src/src/downloads
patches=$src/src/x64/patches

# Compiler flags. -O2 and the defines are those of the ccx 2.23 Linux Makefile. GCC 14 made
# some old C errors (int and pointer mixed, a return value in a void function) and Fortran
# argument mismatches hard errors; the two flags below make them warnings again, as with
# GCC 13 and older. No -march: plain x86-64.
SPOOLES_CFLAGS="-O2 -fpermissive"
ARPACK_FFLAGS="-O2 -fallow-argument-mismatch"
CCX_CFLAGS="-Wall -O2 -fpermissive -I ../../../SPOOLES.2.2 -DARCH=\"Linux\" -DSPOOLES -DARPACK -DMATRIXSTORAGE -DNETWORKOUT"
CCX_FFLAGS="-Wall -O2 -cpp -fopenmp"
# The GCC runtime libraries ccx loads that a plain AlmaLinux 8 does not install.
RUNTIME_LIBS="libgfortran.so.5 libquadmath.so.0 libgomp.so.1"

rm -rf "$work"/* "$out"/*
cd "$work"
# --no-same-owner: the box may run as root; the sources then still belong to the developer.

# SPOOLES 2.2, with the hash overflow fix of the Windows build (I2Ohash/src/util.c) and the
# fix README.INSTALL names (Tree/src/makeGlobalLib lists drawTree.c, the file is draw.c).
mkdir SPOOLES.2.2
(cd SPOOLES.2.2 && tar --no-same-owner -xzf "$downloads/spooles.2.2.tgz")
cp "$patches/SPOOLES.2.2/I2Ohash/src/util.c" SPOOLES.2.2/I2Ohash/src/util.c
sed -i 's/drawTree\.c/draw.c/' SPOOLES.2.2/Tree/src/makeGlobalLib
make -C SPOOLES.2.2 lib CC=gcc "CFLAGS=$SPOOLES_CFLAGS" RANLIB=ranlib

# ARPACK 96 and its patch, with the Windows build's UTIL/second.f (ETIME as gfortran has it).
# The library is made folder by folder: ARPACK's own "make lib" loop ignores a failed folder.
tar --no-same-owner -xzf "$downloads/arpack96.tar.gz"
tar --no-same-owner -xzf "$downloads/arpack96_patch.tar.gz"
cp "$patches/ARPACK/UTIL/second.f" ARPACK/UTIL/second.f
for dir in BLAS LAPACK UTIL SRC; do
    make -C "ARPACK/$dir" home="$work/ARPACK" PLAT=INTEL FC=gfortran "FFLAGS=$ARPACK_FFLAGS" \
        MAKE=make single double complex complex16
done
ranlib ARPACK/libarpack_INTEL.a

# CalculiX ccx 2.23, its Linux Makefile.
tar --no-same-owner -xjf "$downloads/ccx_2.23.src.tar.bz2"
make -C CalculiX/ccx_2.23/src -j "$jobs" CC=gcc "CFLAGS=$CCX_CFLAGS" "FFLAGS=$CCX_FFLAGS" ccx_2.23

cp CalculiX/ccx_2.23/src/ccx_2.23 "$out/ccx"
for lib in $RUNTIME_LIBS; do
    cp -L "/usr/lib64/$lib" "$out/$lib"
done
patchelf --force-rpath --set-rpath '$ORIGIN' "$out/ccx"
mkdir "$out/licences"
cp /usr/share/licenses/libgcc/COPYING3 /usr/share/licenses/libgcc/COPYING.RUNTIME \
    /usr/share/licenses/libquadmath/COPYING.LIB.libquadmath "$out/licences/"
rpm -q --qf '%{NAME} %{VERSION}-%{RELEASE}\n' libgfortran libquadmath libgomp libgcc > "$out/versions.txt"
