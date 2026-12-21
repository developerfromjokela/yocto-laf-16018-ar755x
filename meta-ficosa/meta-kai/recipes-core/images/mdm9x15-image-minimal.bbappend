require meta-common-kai/recipes-core/images/common-kai-image.inc

# Install ppp modules
IMAGE_INSTALL += "kernel-module-ppp-generic"
IMAGE_INSTALL += "kernel-module-ppp-async"

# Set a root password
inherit extrausers
EXTRA_USERS_PARAMS = "usermod -p `echo "TeLxfWj3aDbRQEd/" | openssl passwd -stdin` root"
