ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LEE

LEE_FILES = Tweak.xm
LEE_FRAMEWORKS = UIKit
LEE_INSTALL_TARGET_PROCESSES = *

include $(THEOS_MAKE_PATH)/tweak.mk
