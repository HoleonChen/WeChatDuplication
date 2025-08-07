//
//  SessionPathDB.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import <Foundation/Foundation.h>
#import <WCDB/WCDBObjc.h>

NS_ASSUME_NONNULL_BEGIN

@interface SessionList : NSObject <WCTTableCoding>

@property(nonatomic, assign)NSInteger identifier;
@property(nonatomic, strong)NSString* path;
@property(nonatomic, strong)NSString* name;
@property(nonatomic, strong)NSString* avatarPath;
@property(nonatomic, strong)NSDate* lastActiveTime;

WCDB_PROPERTY(identifier)
WCDB_PROPERTY(path)
WCDB_PROPERTY(name)
WCDB_PROPERTY(avatarPath)
WCDB_PROPERTY(lastActiveTime)

@end

NS_ASSUME_NONNULL_END
