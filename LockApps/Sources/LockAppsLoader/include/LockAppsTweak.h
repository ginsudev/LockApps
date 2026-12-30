//
//  LockAppsTweak.h
//  LockApps
//
//  ObjC interface for the Swift LockAppsTweak class.
//  Named uniquely because every tweak in SpringBoard shares one ObjC class namespace.
//

#import <Foundation/Foundation.h>

@interface LockAppsTweak : NSObject
+ (void)setup;
@end
