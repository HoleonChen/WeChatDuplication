//
//  UserDelegate.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/4.
//

#import <Foundation/Foundation.h>
#import <WCDB/WCDBObjc.h>
#import "UserProfile.h"
#import "UserModel.h"
#import "UserDataBaseManager.h"
#import "UserProfile+WCTTableCoding.h"

NS_ASSUME_NONNULL_BEGIN

@interface UserDelegate : NSObject

@property(nonatomic, strong) UserDataBaseManager *userDBManager;
@property(nonatomic, strong) NSString *homePath;
@property(nonatomic, strong) WCTDatabase *userProfileDB;
@property(nonatomic, assign) NSInteger identifier;  //token
@property(nonatomic, assign) BOOL isLoggedIn;

+ (instancetype)sharedInstance;

- (BOOL)loginWithUsername:(NSString *)username password:(NSString *)password;
- (void)logout;

- (void)UserProfileDBInit;
- (void)SignInWithIdentifier:(NSInteger)identifier;
- (NSInteger)GetIdentifier;
- (BOOL)UserProfileAdd:(UserProfile *)userProfile;
- (UserProfile *)GetUserWithIdentifier:(NSInteger)targetIdentifier;
- (BOOL)AvatarUpdateWithIdentifier:(NSInteger)identifier WithPath:(NSString *)path;
- (NSString *)GetAvatarPathWithIdentifier:(NSInteger)identifier;
- (NSString *)GetAvatarPathWithUserName:(NSString *)userName;

@end

NS_ASSUME_NONNULL_END
