#import <UIKit/UIKit.h>

static NSString * const kTelegramURLString =
    @"https://t.me/+oM_WXvmVFX4zMmY1";

static void OpenTelegramOnLaunch(void) {
    UIApplication *application = UIApplication.sharedApplication;
    if (!application) {
        return;
    }

    NSURL *url = [NSURL URLWithString:kTelegramURLString];
    if (!url) {
        return;
    }

    dispatch_async(dispatch_get_main_queue(), ^{
        [application openURL:url
                     options:@{}
           completionHandler:nil];
    });
}

%hook UIApplication

- (void)applicationDidBecomeActive:(UIApplication *)application {
    %orig;
    OpenTelegramOnLaunch();
}

%end
