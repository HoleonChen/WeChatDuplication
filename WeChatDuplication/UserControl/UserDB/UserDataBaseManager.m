//
//  UserDBManager.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/7/26.
//

#import "UserDataBaseManager.h"
#import "UserModel.h"

@implementation UserDataBaseManager

#pragma mark -- 单例模式

+ (instancetype)shared{
    static UserDataBaseManager *instance = nil;
        static dispatch_once_t onceToken;
        dispatch_once(&onceToken, ^{
            instance = [[UserDataBaseManager alloc] init];
        });
        return instance;
}

#pragma mark -- 初始化及增删查改

- (void)DatabaseInit{
    NSString *homePath = NSHomeDirectory();
    NSString *path = [homePath stringByAppendingPathComponent:@"user.db"];
        self.userDatabase = [[WCTDatabase alloc] initWithPath:path];
        [self.userDatabase createTable:@"UserModel" withClass:UserModel.class];
}

- (BOOL)DatabaseInsert:(UserModel *)user{
    if(!user || !self.userDatabase){
        return NO;
    }
    return [self.userDatabase insertObject:user intoTable:@"UserModel"];
}

- (BOOL)DatabaseUpdate:(UserModel *)user{
    if(!user || !self.userDatabase){
        return NO;
    }
    
    return [self.userDatabase updateTable:@"UserModel" setProperties:@"passWord" toObject:user where:@{@"identifier":@(user.identifier)}];
}

- (UserModel *)DatabaseGetWithUserName:(NSString *)userName{
    if (!self.userDatabase) {
            return nil;
        }
    return [self.userDatabase getObjectsOfClass:UserModel.class fromTable:@"UserModel" where:@{@"userName":userName}].firstObject;
}

- (UserModel *)DatabaseGetWithUserID:(NSInteger)identifier{
    if (!self.userDatabase) {
            return nil;
        }
    return [self.userDatabase getObjectOfClass:UserModel.class fromTable:@"UserModel" where:@{@"identifier":@(identifier)}];
}

@end
