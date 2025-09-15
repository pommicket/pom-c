PROFILE ?= Release
BUILD_DIR ?= $(PROFILE)
__build:
	mkdir -p $(BUILD_DIR)
	P=`pwd` && cd $(BUILD_DIR) && cmake -DCMAKE_BUILD_TYPE=$(PROFILE) -DCMAKE_EXPORT_COMPILE_COMMANDS=1 $$P
	make -j16 -C $(BUILD_DIR)

.PHONY: __build
