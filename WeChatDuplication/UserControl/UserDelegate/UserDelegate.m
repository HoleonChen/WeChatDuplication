//
//  UserDelegate.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/4.
//

#import "UserDelegate.h"
#import "AppDelegate.h"

@implementation UserDelegate

+ (instancetype)sharedInstance {
    static UserDelegate *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[UserDelegate alloc] init];
        [sharedInstance UserProfileDBInit]; // 初始化数据库
    });
    return sharedInstance;
}

- (void)SignInWithIdentifier:(NSInteger)identifier{
    self.identifier = identifier;
    self.isLoggedIn = YES; // 设置登录状态
    [[NSUserDefaults standardUserDefaults] setBool:YES forKey:@"isLoggedIn"];
    [[NSUserDefaults standardUserDefaults] setInteger:identifier forKey:@"currentUserId"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

- (BOOL)loginWithUsername:(NSString *)username password:(NSString *)password {
    self.userDBManager = [[UserDataBaseManager alloc] init];
    if ([username isEqualToString:@"admin"] && [password isEqualToString:@"123456"]) {
        NSInteger userId = [self.userDBManager DatabaseGetWithUserName:username].identifier;
        [self SignInWithIdentifier:userId];
        
        // 切换到主界面
        dispatch_async(dispatch_get_main_queue(), ^{
            AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
            [appDelegate switchToMainInterface];
        });
        
        return YES;
    }
    return NO;
}

- (void)logout {
    self.isLoggedIn = NO;
    self.identifier = 0;
    
    // 清除登录状态
    [[NSUserDefaults standardUserDefaults] setBool:NO forKey:@"isLoggedIn"];
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"currentUserId"];
    [[NSUserDefaults standardUserDefaults] synchronize];
    
    // 切换到登录界面
    dispatch_async(dispatch_get_main_queue(), ^{
        AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
        [appDelegate switchToLoginInterface];
    });
}

- (NSInteger)GetIdentifier{
    return self.identifier;
}

- (void)UserProfileDBInit{
    self.homePath = NSHomeDirectory();
    NSString *userProfilePath = [self.homePath stringByAppendingPathComponent:@"userProfile.db"];
    self.userProfileDB = [[WCTDatabase alloc] initWithPath:userProfilePath];
    [self.userProfileDB createTable:@"UserProfile" withClass:UserProfile.class];
}

- (BOOL)UserProfileAdd:(UserProfile *)userProfile{
    if(!userProfile||!self.userProfileDB){
        return NO;
    }
    return [self.userProfileDB insertObject:userProfile intoTable:@"UserProfile"];
}

- (UserProfile *)GetUserWithIdentifier:(NSInteger)identifier{
    return [self.userProfileDB getObjectOfClass:UserProfile.class fromTable:@"UserProfile" where:@{@"userIdentifier":@(identifier)}];
}

- (BOOL)AvatarUpdateWithIdentifier:(NSInteger)identifier WithPath:(nonnull NSString *)path{
    if(!self.userProfileDB){
        return NO;
    }
    return [self.userProfileDB updateTable:@"UserProfile" setProperty:UserProfile.avatarPath toValue:path where:UserProfile == identifier];
}

- (NSString *)GetAvatarPathWithIdentifier:(NSInteger)identifier{
    if(!self.userProfileDB){
        return nil;
    }
    UserProfile *userProfile =  [self.userProfileDB getObjectOfClass:UserProfile.class fromTable:@"UserProfile" where:@{@"userIdentifier":@(identifier)}];
    return userProfile.avatarPath;
}

- (NSString *)GetAvatarPathWithUserName:(NSString *)userName{
    UserProfile *userProfile =  [self.userProfileDB getObjectOfClass:UserProfile.class fromTable:@"UserProfile" where:@{@"userName":userName}];
    return userProfile.avatarPath;
}

@end
