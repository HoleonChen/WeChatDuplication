//
//  Session.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import <Foundation/Foundation.h>
#import "WCDB/WCDBObjc.h"

NS_ASSUME_NONNULL_BEGIN

@interface MessageList : NSObject <WCTTableCoding>

@property(nonatomic, strong)NSDate* date;
@property(nonatomic, strong)NSString* messageContent;
@property(nonatomic, assign)NSInteger userIdentifier;

WCDB_PROPERTY(date)
WCDB_PROPERTY(messageContent)
WCDB_PROPERTY(userIdentifier)

@end

NS_ASSUME_NONNULL_END
