//
//  Moment.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/6.
//

#import <Foundation/Foundation.h>
#import <WCDB/WCDBObjc.h>

NS_ASSUME_NONNULL_BEGIN

@interface Moment : NSObject <WCTTableCoding>

@property(nonatomic, assign)NSTimeInterval *date;
@property(nonatomic, assign)NSInteger ownerIdentifier;
@property(nonatomic, strong)NSString *text;
@property(nonatomic, strong)NSArray<NSString *> *picPath;

WCDB_PROPERTY(date)
WCDB_PROPERTY(ownerIdentifier)
WCDB_PROPERTY(text)
WCDB_PROPERTY(picPath)

@end

NS_ASSUME_NONNULL_END
