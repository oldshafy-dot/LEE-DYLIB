ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = X

X_FILES = Tweak.xm
X_FRAMEWORKS = UIKit
X_INSTALL_TARGET_PROCESSES = *

include $(THEOS_MAKE_PATH)/tweak.mk
