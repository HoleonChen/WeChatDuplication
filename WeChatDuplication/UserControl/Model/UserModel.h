//
//  UserModel.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/7/22.
//

#import <Foundation/Foundation.h>
#import <WCDB/WCDBObjc.h>


NS_ASSUME_NONNULL_BEGIN

@interface UserModel : NSObject <WCTTableCoding>

@property(nonatomic, assign) NSInteger identifier;
@property(nonatomic, strong) NSString *userName;
@property(nonatomic, strong) NSString *passWord;

WCDB_PROPERTY(identifier)
WCDB_PROPERTY(userName)
WCDB_PROPERTY(passWord)

@end

NS_ASSUME_NONNULL_END
