#import <UIKit/UIKit.h>

%hook SBHomeScreenViewController
- (void)viewDidAppear:(BOOL)animated {
    %orig;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        NSLog(@"[CarSplit] Tweak da nap thanh cong vao SpringBoard (iOS 15-16 Rootless)!");
    });
}
%end