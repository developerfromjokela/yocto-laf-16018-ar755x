
#BUILD_PATCH := $(shell meta-ficosa/build.sh $(MAKECMDGOALS) >&2 && echo 0 || echo 1)

#ifeq ($(BUILD_PATCH),0)
	include meta-swi-extras/external.mk
#endif
