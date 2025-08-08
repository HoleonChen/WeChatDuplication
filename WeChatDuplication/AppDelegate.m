//
//  AppDelegate.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/7/22.
//

#import "AppDelegate.h"
#import "SignInVC.h"
#import "UserDelegate.h"
#import "MainTabBarController.h"


@interface AppDelegate ()

@end

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] init];
    BOOL isLoggedIn = [[NSUserDefaults standardUserDefaults] boolForKey:@"isLoggedIn"];
        if (isLoggedIn) {
            // 如果已登录，恢复用户状态
            NSInteger userId = [[NSUserDefaults standardUserDefaults] integerForKey:@"currentUserId"];
            [[UserDelegate sharedInstance] SignInWithIdentifier:userId];
            [self switchToMainInterface];
        } else {
            [self switchToLoginInterface];
        }
    [self.window makeKeyAndVisible];
    return YES;
}

// 切换到主界面
- (void)switchToMainInterface {
    // 1. 创建主界面控制器
    MainTabBarController *mainVC = [[MainTabBarController alloc] init];
    
    // 2. 嵌入导航控制器（可选，根据需求）
    UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:mainVC];
    
    // 3. 设置导航栏样式
    if (@available(iOS 13.0, *)) {
        UINavigationBarAppearance *appearance = [[UINavigationBarAppearance alloc] init];
        [appearance configureWithOpaqueBackground];
        appearance.backgroundColor = [UIColor colorWithRed:90/255.0 green:195/255.0 blue:75/255.0 alpha:1.0];
        appearance.titleTextAttributes = @{NSForegroundColorAttributeName: [UIColor whiteColor]};
        
        navController.navigationBar.standardAppearance = appearance;
        navController.navigationBar.scrollEdgeAppearance = appearance;
    } else {
        navController.navigationBar.barTintColor = [UIColor colorWithRed:90/255.0 green:195/255.0 blue:75/255.0 alpha:1.0];
        navController.navigationBar.titleTextAttributes = @{NSForegroundColorAttributeName: [UIColor whiteColor]};
    }
    
    // 4. 设置窗口根控制器
    self.window.rootViewController = navController;
    
    // 5. 添加切换动画
    [UIView transitionWithView:self.window
                      duration:0.5
                       options:UIViewAnimationOptionTransitionCrossDissolve
                    animations:nil
                    completion:nil];
}

// 切换到登录界面
- (void)switchToLoginInterface {
    // 1. 创建登录页面
    SignInVC *loginVC = [[SignInVC alloc] init];
    
    // 2. 嵌入导航控制器（可选）
    UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:loginVC];
    
    // 3. 设置导航栏透明
    if (@available(iOS 13.0, *)) {
        UINavigationBarAppearance *appearance = [[UINavigationBarAppearance alloc] init];
        [appearance configureWithTransparentBackground];
        navController.navigationBar.standardAppearance = appearance;
        navController.navigationBar.scrollEdgeAppearance = appearance;
    } else {
        [navController.navigationBar setBackgroundImage:[UIImage new] forBarMetrics:UIBarMetricsDefault];
        navController.navigationBar.shadowImage = [UIImage new];
        navController.navigationBar.translucent = YES;
    }
    
    // 4. 设置窗口根控制器
    self.window.rootViewController = navController;
    
    // 5. 添加切换动画
    [UIView transitionWithView:self.window
                      duration:0.5
                       options:UIViewAnimationOptionTransitionFlipFromRight
                    animations:nil
                    completion:nil];
}

@end
