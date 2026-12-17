#import <UIKit/UIKit.h>

static NSString * const kTelegramURLString =
    @"https://t.me/+oM_WXvmVFX4zMmY1";

static BOOL gDidOpenTelegram = NO;

static void OpenTelegramOnce(void) {
    if (gDidOpenTelegram) {
        return;
    }

    UIApplication *application = UIApplication.sharedApplication;
    if (!application) {
        return;
    }

    gDidOpenTelegram = YES;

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
    OpenTelegramOnce();
}

%end
