TARGET := iphone:clang:latest:14.0
ARCHS := arm64 arm64e
THEOS_PACKAGE_SCHEME := rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := CMBTweak
CMBTweak_FILES := Tweak.x
CMBTweak_FRAMEWORKS := UIKit Foundation
CMBTweak_CFLAGS := -fobjc-arc -O2

include $(THEOS_MAKE_PATH)/tweak.mk
