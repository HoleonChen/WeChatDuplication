//
//  AppDelegate.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/7/22.
//

#import <UIKit/UIKit.h>

@interface AppDelegate : UIResponder <UIApplicationDelegate>

@property (nonatomic, strong) UIWindow *window;

- (void)switchToMainInterface;
- (void)switchToLoginInterface;

@end

