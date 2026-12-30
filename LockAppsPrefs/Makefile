include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = LockAppsPrefs

# Inherited from the root Makefile via `export PACKAGE_VERSION`.
PACKAGE_VERSION ?= 0.0.0

LockAppsPrefs_FRAMEWORKS = SwiftUI
LockAppsPrefs_FILES = $(shell find Sources/LockAppsPrefs -name '*.swift') $(shell find Sources/LockAppsPrefsC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
LockAppsPrefs_SWIFTFLAGS = -ISources/LockAppsPrefsC/include
LockAppsPrefs_INSTALL_PATH = /Library/PreferenceBundles
LockAppsPrefs_CFLAGS = -fobjc-arc -ISources/LockAppsPrefsC/include

include $(THEOS_MAKE_PATH)/bundle.mk

# Inject the package version into the staged bundle's Info.plist.
after-LockAppsPrefs-stage::
	@plutil -replace CFBundleShortVersionString -string "$(PACKAGE_VERSION)" \
		"$(THEOS_STAGING_DIR)/Library/PreferenceBundles/LockAppsPrefs.bundle/Info.plist"
	@plutil -replace CFBundleVersion -string "$(PACKAGE_VERSION)" \
		"$(THEOS_STAGING_DIR)/Library/PreferenceBundles/LockAppsPrefs.bundle/Info.plist"
