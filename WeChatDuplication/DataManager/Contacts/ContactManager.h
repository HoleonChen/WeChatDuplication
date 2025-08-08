//
//  ContactManager.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import <Foundation/Foundation.h>
#import "Contact.h"
#import "UserDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface ContactManager : NSObject

- (BOOL)ContactDBInitWithIdentifier:(NSInteger)userIdentifier;
- (void)ContactAdd:(Contact *)newContact WithIdentifier:(NSInteger)userIdentifier;
- (void)RemoveContactWithIdentifier:(NSInteger)targetIdentifier WithUserIdentifier:(NSInteger)userIdentifier;
- (NSArray<Contact *> *)GetAllContactsWithIdentifier:(NSInteger)userIdentifier;
- (BOOL)isUserExist:(NSInteger)targetIdentifier Withidentifier:(NSInteger)userIdentifier;

@end

NS_ASSUME_NONNULL_END
