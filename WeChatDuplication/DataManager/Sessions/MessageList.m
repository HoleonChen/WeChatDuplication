//
//  Session.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import "MessageList.h"

@implementation MessageList

WCDB_IMPLEMENTATION(MessageList)

WCDB_SYNTHESIZE(date)
WCDB_SYNTHESIZE(messageContent)
WCDB_SYNTHESIZE(userIdentifier)

@end
