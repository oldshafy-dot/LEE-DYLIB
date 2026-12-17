#import <UIKit/UIKit.h>

static NSString * const kTelegramDeepLink =
    @"tg://join?invite=oM_WXvmVFX4zMmY1";

static NSString * const kTelegramWebLink =
    @"https://t.me/+oM_WXvmVFX4zMmY1";

static void OpenTelegramOnLaunch(void) {
    UIApplication *application = UIApplication.sharedApplication;
    if (!application) {
        return;
    }

    dispatch_async(dispatch_get_main_queue(), ^{
        NSURL *deepLink = [NSURL URLWithString:kTelegramDeepLink];
        if (!deepLink) {
            return;
        }

        [application openURL:deepLink
                     options:@{}
           completionHandler:^(BOOL success) {
            if (!success) {
                NSURL *webLink = [NSURL URLWithString:kTelegramWebLink];
                if (webLink) {
                    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)),
                                   dispatch_get_main_queue(), ^{
                        [application openURL:webLink
                                     options:@{}
                           completionHandler:nil];
                    });
                }
            }
        }];
    });
}

%hook UIApplication

- (void)applicationDidBecomeActive:(UIApplication *)application {
    %orig;
    OpenTelegramOnLaunch();
}

%end
