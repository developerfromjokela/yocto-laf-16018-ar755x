#!/bin/bash

# This patch modifies SWI build system:
# meta-swi-extras/build.sh, meta-swi-extras/external.mk, etc
# Different Yoctos could use different patches, a patch can be provided by machine
# To create a new patch when SWI do changes in its files do the following:
# Go to the base Yocto directory
# git init
# git add meta-swi-extras/build.sh meta-swi-extras/external.mk # and any other file needed
# git commit -m "Adding files to include in the patch"
# Do the changes you need
# git diff > meta-ficosa/build.patch
# rm -rf .git

# "Path to modify SWI build system, adding meta-ficosa layer and creating new machines"

PATCH=meta-ficosa/build_$1.patch

if [ ! -f $PATCH ];
then
   exit 0
fi


## Compilation of LAF in ALPHA3/BETA1 kai-evo machines

if [ "$1" == "kai-evo-ar8" ] || [ "$1" == "kai-evo-sl6" ]; then
   actdir=$(pwd)
   scriptdir=$(cd $(dirname ${0}); pwd)
   cd $actdir
   yoctodir="$scriptdir/.."

   LAF_PACKAGE="$yoctodir/LAF_PACKAGE"
   if [ -e $LAF_PACKAGE ]; then

      LAF_PACKAGE_TBZ="$yoctodir/meta-ficosa/common/recipes-legato/legato-af/files/$(cat $LAF_PACKAGE)"
      if [ -e "$LAF_PACKAGE_TBZ" ]; then

         LAF_DIR="$yoctodir/legato"
         if [ -d $LAF_DIR ]; then
            rm -rf $LAF_DIR
         fi
         tar xjvf $LAF_PACKAGE_TBZ -C $yoctodir
         mv $yoctodir/legato* $LAF_DIR

         #Only in beta1: secstore "patches"
#         cp $yoctodir/meta-ficosa/meta-kai-evo/recipes-legato/legato-af/files/2017-01-31_fr18h45_gerrit-c-11173-7_ar758x_libComponent_le_pa.so $LAF_DIR/platformAdaptor/qmi/bin/ar758x/components/le_pa/libComponent_le_pa.so
         cp $yoctodir/meta-ficosa/meta-kai-evo/recipes-legato/legato-af/files/libComponent_le_pa_gnss.so $LAF_DIR/platformAdaptor/qmi/bin/ar758x/components/le_pa_gnss/libComponent_le_pa_gnss.so

        if [ ! -f $yoctodir/meta-swi-extras/meta-swi-bin/files/sierra-bin.tar.bz2_bak ]; then        
            mv $yoctodir/meta-swi-extras/meta-swi-bin/files/sierra-bin.tar.bz2 $yoctodir/meta-swi-extras/meta-swi-bin/files/sierra-bin.tar.bz2_bak
            #TODO in case sierra is not going no send anythin new:
            cp $yoctodir/meta-ficosa/meta-kai-evo/recipes-core/sierra/files/sierra-bin.tar.bz2 $yoctodir/meta-swi-extras/meta-swi-bin/files/sierra-bin.tar.bz2
         fi
      else
         echo "LAF package $LAF_PACKAGE_TBZ does not exist, will not compile LAF"
      fi
    else
      echo "LAF_PACKAGE file does not exist, will not compile LAF"
   fi
fi


git apply --reverse --check $PATCH 2> /dev/null
if [ $? != 0 ]; then
    echo "Ficosa patch to configure build system has not been aplied"
    git apply $PATCH
    if [ $? != 0 ]; then
        echo "Ficosa patch to configure build system had an error while applying"
        exit 1
    else
        echo "Ficosa patch to configure build system has been applied succesfully"
    fi
fi

exit 0
