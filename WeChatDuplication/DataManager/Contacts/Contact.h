//
//  Contact.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import <Foundation/Foundation.h>
#import <WCDB/WCDBObjc.h>

NS_ASSUME_NONNULL_BEGIN

@interface Contact : NSObject <WCTTableCoding>

@property(nonatomic, strong)NSString *userName;
@property(nonatomic, assign)NSInteger userIdentifier;
@property(nonatomic, strong)NSString *avatarPath;

WCDB_PROPERTY(userName)
WCDB_PROPERTY(userIdentifier)
WCDB_PROPERTY(avatarPath)

@end

NS_ASSUME_NONNULL_END
