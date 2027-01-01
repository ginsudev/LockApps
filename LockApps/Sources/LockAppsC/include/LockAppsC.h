//
//  LockAppsC.h
//  LockApps
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

#pragma mark - Applications

@interface SBApplication : NSObject
@property (nonatomic, readonly, nullable) NSString *displayName;
@end

@interface SBApplicationController : NSObject
+ (nullable instancetype)sharedInstance;
- (nullable SBApplication *)applicationWithBundleIdentifier:(NSString *)identifier;
@end

#pragma mark - Appearance

/// A part of the lock screen, such as the date, and how a page wants it to look.
@interface CSComponent : NSObject
+ (instancetype)dateView;
+ (instancetype)proudLock;
+ (instancetype)quickActions;
+ (instancetype)controlCenterGrabber;
+ (instancetype)footerCallToActionLabel;
+ (instancetype)footerStatusLabel;
+ (instancetype)homeAffordance;
- (instancetype)priority:(NSInteger)priority;
- (instancetype)hidden:(BOOL)isHidden;
/// Its meaning depends on the component. For the home indicator, 1 hides the "Swipe up to open" hint.
- (instancetype)flag:(NSInteger)flag;
@end

@interface CSAppearance : NSObject
- (void)addComponent:(CSComponent *)component;
@end

#pragma mark - Pages

@class CSCoverSheetViewController;

@protocol CSPageViewControllerProtocol <NSObject>
@optional
/// iOS finds pages by this rather than by class. Only the camera page has one.
@property (nonatomic, readonly, copy) NSString *pageRole;
@end

/// What the lock screen allows while a page is showing.
@interface CSBehavior : NSObject
- (void)addRestrictedCapabilities:(NSUInteger)capabilities;
@end

/// A page that you can swipe to on the lock screen.
@interface CSPageViewController : UIViewController <CSPageViewControllerProtocol>
@property (nonatomic, weak, nullable) CSCoverSheetViewController *coverSheetViewController;
- (void)aggregateAppearance:(CSAppearance *)appearance;
- (void)aggregateBehavior:(CSBehavior *)behavior;
- (void)willTransitionToVisible:(BOOL)isVisible NS_SWIFT_NAME(willTransition(toVisible:));
- (void)didTransitionToVisible:(BOOL)isVisible NS_SWIFT_NAME(didTransition(toVisible:));
@end

/// Owns the lock screen's pages. Notification Center uses the same ones.
@interface CSCoverSheetViewController : UIViewController
/// These return `NSNotFound` if there's no such page.
- (NSUInteger)_indexOfPageViewControllerForRole:(NSString *)role;
- (NSUInteger)_indexOfCameraPage;
- (void)activatePage:(NSUInteger)index animated:(BOOL)isAnimated withCompletion:(nullable void (^)(void))completion NS_SWIFT_DISABLE_ASYNC;
- (void)activateCameraViewAnimated:(BOOL)isAnimated sendingActions:(nullable NSSet *)actions completion:(nullable void (^)(void))completion NS_SWIFT_DISABLE_ASYNC;
@end

@interface SBLockScreenManager : NSObject
@property (nonatomic, readonly, nullable) CSCoverSheetViewController *coverSheetViewController;
+ (nullable instancetype)sharedInstance;
@end

/// Pulls the lock screen down over whatever is on screen, as Notification Center.
@interface SBCoverSheetPresentationManager : NSObject
/// The first is from iOS 27 and the second is earlier. Check which one there is before calling it.
+ (nullable instancetype)sharedInstanceForMainDisplay NS_SWIFT_NAME(mainDisplayInstance());
+ (nullable instancetype)sharedInstance;
- (BOOL)isPresented;
- (void)setCoverSheetPresented:(BOOL)isPresented animated:(BOOL)isAnimated withCompletion:(nullable void (^)(void))completion NS_SWIFT_DISABLE_ASYNC;
@end

@interface SBControlCenterController : NSObject
- (BOOL)isPresented;
- (void)dismissAnimated:(BOOL)isAnimated;
@end

/// SpringBoard's window scenes each have their own Control Center. Check that the scene has this before calling it.
@interface UIWindowScene (LockApps)
- (nullable SBControlCenterController *)controlCenterController;
@end

#pragma mark - Quick actions

@interface CSQuickActionsViewController : UIViewController
@end

/// The flashlight or camera button, before iOS 18.
@interface CSQuickActionsButton : UIControl
@property (nonatomic, readonly) NSInteger type;
@end

NS_ASSUME_NONNULL_END
