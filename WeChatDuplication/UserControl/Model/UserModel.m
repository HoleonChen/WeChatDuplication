//
//  UserModel.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/7/22.
//

#import "UserModel.h"

@implementation UserModel

WCDB_IMPLEMENTATION(UserModel)

WCDB_SYNTHESIZE(identifier)
WCDB_SYNTHESIZE(userName)
WCDB_SYNTHESIZE(passWord)

WCDB_PRIMARY(identifier)

@end
