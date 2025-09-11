PROFILE ?= release
BUILD_DIR ?= $(PROFILE)
__build:
	@[ -d $(BUILD_DIR) ] || meson setup --buildtype $(PROFILE) $(BUILD_DIR)
	ninja -C $(BUILD_DIR)

.PHONY: __build
