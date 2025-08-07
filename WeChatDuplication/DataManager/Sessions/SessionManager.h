//
//  SessionManager.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import <Foundation/Foundation.h>
#import "MessageList.h"
#import "SessionList.h"
#import "UserDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface SessionManager : NSObject

@property(nonatomic, strong)WCTDatabase* sessionListDB;
@property(nonatomic, strong)UserDelegate* userDelegate;

#pragma mark -- SessionListDB 方法

- (void)SessionListDBInitWithIdentifier:(NSInteger)userIdentifier;
- (SessionList *)CreateSessionWithIdentifier:(NSInteger)targetIdentifier WithName:(NSString *)targetName;
- (BOOL)SessionAdd:(SessionList *)session;
- (BOOL)SessionRemove:(NSInteger)identifier;
- (NSString *)GetMessageListPathWithSessionIdentifier:(NSInteger)sessionIdentifier;
- (NSArray<SessionList *> *)GetAllSessions;

#pragma mark -- MessageListDB 方法

- (void)NewMessageWithIdentifier:(NSInteger)userIdentifier WithMessage:(NSString *)message WithSessionIdentifier:(NSInteger)sessionIdentifier;
- (NSArray<MessageList *> *)GetAllMessageWithSessionIdentifier:(NSInteger)sessionIdentifier;

@end

NS_ASSUME_NONNULL_END
