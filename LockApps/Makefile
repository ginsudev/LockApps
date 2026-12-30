MODULES = shook

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LockApps

LockApps_PRIVATE_FRAMEWORKS = SpringBoard CoverSheet
LockApps_FILES = $(shell find Sources/LockApps -name '*.swift')
LockApps_FILES += $(shell find Sources/LockAppsC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
LockApps_FILES += $(shell find Sources/LockAppsLoader -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
LockApps_SWIFTFLAGS = -ISources/LockAppsC/include
LockApps_CFLAGS = -fobjc-arc -ISources/LockAppsC/include -ISources/LockAppsLoader/include

include $(THEOS_MAKE_PATH)/tweak.mk
