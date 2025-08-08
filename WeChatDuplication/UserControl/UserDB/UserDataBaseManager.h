//
//  UserDBManager.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/7/26.
//

#import <Foundation/Foundation.h>
#import <WCDB/WCDBObjc.h>
#import "UserModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface UserDataBaseManager : NSObject

@property(nonatomic, strong) WCTDatabase *userDatabase;

+ (instancetype)shared;

- (void)DatabaseInit;
- (BOOL)DatabaseInsert:(UserModel *)user;
- (BOOL)DatabaseUpdate:(UserModel *)user;
- (UserModel *)DatabaseGetWithUserName:(NSString *)userName;
- (UserModel *)DatabaseGetWithUserID:(NSInteger)identifier

@end

NS_ASSUME_NONNULL_END
