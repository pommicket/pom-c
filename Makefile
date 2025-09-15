PROFILE ?= release
BUILD_DIR ?= $(PROFILE)
__build:
	mkdir -p $(BUILD_DIR)
	P=`pwd` && cd $(BUILD_DIR) && cmake $$P
	make -j16 -C $(BUILD_DIR)

.PHONY: __build
