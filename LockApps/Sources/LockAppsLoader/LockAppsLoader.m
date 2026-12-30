//
//  LockAppsLoader.m
//  LockApps
//

#import <LockAppsTweak.h>

__attribute__((constructor)) static void init() {
    [LockAppsTweak setup];
}
