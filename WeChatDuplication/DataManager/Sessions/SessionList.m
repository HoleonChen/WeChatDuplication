//
//  SessionPathDB.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import "SessionList.h"

@implementation SessionList

WCDB_IMPLEMENTATION(SessionList)

WCDB_SYNTHESIZE(identifier)
WCDB_SYNTHESIZE(path)
WCDB_SYNTHESIZE(name)
WCDB_SYNTHESIZE(avatarPath)
WCDB_SYNTHESIZE(lastActiveTime)

@end
