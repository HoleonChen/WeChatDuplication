//
//  ContactManager.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/5.
//

#import "ContactManager.h"

@implementation ContactManager

- (BOOL)ContactDBInitWithIdentifier:(NSInteger)userIdentifier{
    NSString *homePath = NSHomeDirectory();
    NSString *contactPath = [NSString stringWithFormat:@"%@/%ld/%@/%@",homePath,userIdentifier,@"Profile",@"contacts.db"];
    WCTDatabase *contactDB = [[WCTDatabase alloc] initWithPath:contactPath];
    return [contactDB createTable:@"ContactDB" withClass:Contact.class];
}

- (void)ContactAdd:(Contact *)newContact WithIdentifier:(NSInteger)userIdentifier{
    NSString *homePath = NSHomeDirectory();
    NSString *contactPath = [NSString stringWithFormat:@"%@/%ld/%@/%@",homePath,userIdentifier,@"Profile",@"contacts.db"];
    WCTDatabase *contactDB = [[WCTDatabase alloc] initWithPath:contactPath];
    [contactDB insertObject:newContact intoTable:@"ContactDB"];
}

- (void)RemoveContactWithIdentifier:(NSInteger)targetIdentifier WithUserIdentifier:(NSInteger)userIdentifier{
    NSString *homePath = NSHomeDirectory();
    NSString *contactPath = [NSString stringWithFormat:@"%@/%ld/%@/%@",homePath,userIdentifier,@"Profile",@"contacts.db"];
    WCTDatabase *contactDB = [[WCTDatabase alloc] initWithPath:contactPath];
    [contactDB deleteFromTable:@"ContactDB" where:@{@"userIdentifier":@(targetIdentifier)}];
}

- (NSArray<Contact *> *)GetAllContactsWithIdentifier:(NSInteger)userIdentifier{
    NSString *homePath = NSHomeDirectory();
    NSString *contactPath = [NSString stringWithFormat:@"%@/%ld/%@/%@",homePath,userIdentifier,@"Profile",@"contacts.db"];
    WCTDatabase *contactDB = [[WCTDatabase alloc] initWithPath:contactPath];
    NSArray<Contact *> *allContacts = [contactDB getObjectsOfClass:Contact.class fromTable:@"ContactDB"];
    return allContacts;
}

- (BOOL)isUserExist:(NSInteger)targetIdentifier Withidentifier:(NSInteger)userIdentifier{
    NSArray<Contact *> *allContacts = [self GetAllContactsWithIdentifier:userIdentifier];
    for(Contact* contact in allContacts){
        if(contact.userIdentifier == targetIdentifier){
            return true;
        }
    }
    return false;
}

@end
