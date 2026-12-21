require common/recipes-core/images/common-image.inc


# Apply FICOSA USB patch to configure AR7 ACM USB interface as AR8
#IMAGE_INSTALL += "system-core"

# Install ppp modules
IMAGE_INSTALL += "ppp"
IMAGE_INSTALL += "ppp-dialin"
#IMAGE_INSTALL += "kernel-module-ppp-generic"
#IMAGE_INSTALL += "kernel-module-ppp-async"

# Install lrzsz package
IMAGE_INSTALL += "lrzsz"

IMAGE_INSTALL += "paho-mqtt"
