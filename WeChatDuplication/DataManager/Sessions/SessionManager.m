//
//  SessionManager.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import "SessionManager.h"

@implementation SessionManager


#pragma mark -- SessionListDB 方法
- (void)SessionListDBInitWithIdentifier:(NSInteger)identifier{
    NSString *homePath = NSHomeDirectory();
    NSString *userProfilePath = [NSString stringWithFormat:@"%@/%ld/%@",homePath,[[UserDelegate sharedInstance] GetIdentifier],@"Profile"];
    NSString *path = [userProfilePath stringByAppendingPathComponent:@"sessionList.db"];
    self.sessionListDB = [[WCTDatabase alloc] initWithPath:path];
    [self.sessionListDB createTable:@"SessionList" withClass:SessionList.class];
}

- (SessionList *)CreateSessionWithIdentifier:(NSInteger)targetIdentifier WithName:(NSString *)targetName{
    NSString *homePath = NSHomeDirectory();
    NSString *sessionsPath = [NSString stringWithFormat:@"%@/%ld/%@",homePath,[[UserDelegate sharedInstance] GetIdentifier],@"Sessions"];
    NSString *path = [NSString stringWithFormat:@"%@/%ld.db",sessionsPath,targetIdentifier];
    WCTDatabase *messageList = [[WCTDatabase alloc] initWithPath:path];
    [messageList createTable:@"MessageList" withClass:MessageList.class];
    SessionList *newSession = [[SessionList alloc] init];
    newSession.identifier = targetIdentifier;
    newSession.name = targetName;
    newSession.path = path;
    newSession.avatarPath = [[UserDelegate sharedInstance] GetAvatarPathWithIdentifier:targetIdentifier];
    return newSession;
}

- (BOOL)SessionAdd:(SessionList *)session{
    NSString *homePath = NSHomeDirectory();
    NSString *userProfilePath = [NSString stringWithFormat:@"%@/%ld/%@",homePath,[[UserDelegate sharedInstance] GetIdentifier],@"Profile"];
    NSString *path = [userProfilePath stringByAppendingPathComponent:@"sessionList.db"];
    self.sessionListDB = [[WCTDatabase alloc] initWithPath:path];
    return [self.sessionListDB insertObject:session intoTable:@"SessionList"];
}

- (BOOL)SessionRemove:(NSInteger)identifier{
    NSString *homePath = NSHomeDirectory();
    NSString *userProfilePath = [NSString stringWithFormat:@"%@/%ld/%@",homePath,[[UserDelegate sharedInstance] GetIdentifier],@"Profile"];
    NSString *path = [userProfilePath stringByAppendingPathComponent:@"sessionList.db"];
    self.sessionListDB = [[WCTDatabase alloc] initWithPath:path];

    return [self.sessionListDB deleteFromTable:@"SessionList" where:@{@"identifier":@(identifier)}];
}

- (NSString *)GetMessageListPathWithSessionIdentifier:(NSInteger)sessionIdentifier{
    NSString *homePath = NSHomeDirectory();
    NSString *userProfilePath = [NSString stringWithFormat:@"%@/%ld/%@",homePath,[[UserDelegate sharedInstance] GetIdentifier],@"Profile"];
    NSString *path = [userProfilePath stringByAppendingPathComponent:@"sessionList.db"];
    self.sessionListDB = [[WCTDatabase alloc] initWithPath:path];
    NSString *messagePath = [self.sessionListDB getObjectOfClass:SessionList.class fromTable:@"SessionList" where:@{@"identifier":@(sessionIdentifier)}];
    return messagePath;
}

- (NSArray<SessionList *> *)GetAllSessions{
    NSString *homePath = NSHomeDirectory();
    NSString *userProfilePath = [NSString stringWithFormat:@"%@/%ld/%@",homePath,[[UserDelegate sharedInstance] GetIdentifier],@"Profile"];
    NSString *path = [userProfilePath stringByAppendingPathComponent:@"sessionList.db"];
    self.sessionListDB = [[WCTDatabase alloc] initWithPath:path];
    NSArray<SessionList *> *allSessions = [self.sessionListDB getObjectOfClass:SessionList.class fromTable:@[@"lastActiveTime DESC"]];
    return allSessions;
}

#pragma mark -- MessageListDB 方法

- (void)NewMessageWithIdentifier:(NSInteger)userIdentifier WithMessage:(NSString *)message WithSessionIdentifier:(NSInteger)sessionIdentifier{
    NSString *path = [self GetMessageListPathWithSessionIdentifier:sessionIdentifier];
    WCTDatabase *messageList = [[WCTDatabase alloc] initWithPath:path];
    MessageList* newMessage = [[MessageList alloc] init];
    newMessage.userIdentifier = userIdentifier;
    newMessage.messageContent = message;
    NSDate *date        = [NSDate date];
    NSTimeZone *zone    = [NSTimeZone systemTimeZone];
    NSInteger interval  = [zone secondsFromGMTForDate:date];
    NSDate *localDate   = [date dateByAddingTimeInterval:interval];
    newMessage.date = localDate;
    [messageList insertObject:newMessage intoTable:@"MessageList"];
}

- (NSArray<MessageList *> *)GetAllMessageWithSessionIdentifier:(NSInteger)sessionIdentifier{
    NSString *path = [self GetMessageListPathWithSessionIdentifier:sessionIdentifier];
    WCTDatabase *messageList = [[WCTDatabase alloc] initWithPath:path];
    NSArray<MessageList *> *allMessageList = [messageList getObjectOfClass:MessageList.class fromTable:@"MessageList" orders:@[@"date DESC"]];
    return allMessageList;
}



@end
