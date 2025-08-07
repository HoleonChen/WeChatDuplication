//
//  UserProfile.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import <Foundation/Foundation.h>
#import <WCDB/WCDBObjc.h>


NS_ASSUME_NONNULL_BEGIN

@interface UserProfile : NSObject <WCTTableCoding>


@property(nonatomic, strong) NSString *avatarPath;
@property(nonatomic, strong) NSString *sessionsPathDB;
@property(nonatomic, strong) NSString *contactsPathDB;
@property(nonatomic, strong) NSString *momentsPathDB;
@property(nonatomic, assign) NSInteger userIdentifier;


WCDB_PROPERTY(avatarPath)
WCDB_PROPERTY(sessionsPathDB)
WCDB_PROPERTY(contactsPathDB)
WCDB_PROPERTY(momentsPathDB)
WCDB_PROPERTY(userIdentifier)

@end

NS_ASSUME_NONNULL_END
