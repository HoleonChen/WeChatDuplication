//
//  UserProfile.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import "UserProfile.h"

@implementation UserProfile

WCDB_IMPLEMENTATION(UserProfile)

WCDB_SYNTHESIZE(avatarPath)
WCDB_SYNTHESIZE(sessionsPathDB)
WCDB_SYNTHESIZE(contactsPathDB)
WCDB_SYNTHESIZE(momentsPathDB)
WCDB_SYNTHESIZE(userIdentifier)

@end
