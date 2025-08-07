//
//  MomentManager.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/6.
//

#import "MomentManager.h"

@implementation MomentManager

- (void)MomentDBInitWithIdentifier:(NSInteger)userIdentifier{
    NSString *homePath = NSHomeDirectory();
    NSString *momentPath = [NSString stringWithFormat:@"%@/%ld/%@/%@",homePath,static_cast<long>(userIdentifier),@"Profile",@"moments.db"];
    WCTDatabase *momentDB = [[WCTDatabase alloc] initWithPath:momentPath];
    [momentDB createTable:@"MomentDB" withClass:Moment.class];
}

- (void)MomentAdd:(Moment *)newMoment WithIdentifier:(NSInteger)userIdentifier{
    NSString *homePath = NSHomeDirectory();
    NSString *momentPath = [NSString stringWithFormat:@"%@/%ld/%@/%@",homePath,static_cast<long>(userIdentifier),@"Profile",@"moments.db"];
    WCTDatabase *momentDB = [[WCTDatabase alloc] initWithPath:momentPath];
    [momentDB insertObject:newMoment intoTable:@"MomentDB"];
}

- (void)MomentRemoveWithDate:(NSDate *)momentDate WithIdentifier:(NSInteger)userIdentifier{
    NSString *homePath = NSHomeDirectory();
    NSString *momentPath = [NSString stringWithFormat:@"%@/%ld/%@/%@",homePath,static_cast<long>(userIdentifier),@"Profile",@"moments.db"];
    WCTDatabase *momentDB = [[WCTDatabase alloc] initWithPath:momentPath];
    [momentDB deleteFromTable:@"MomentDB" where:Moment.date == momentDate];
}


- (NSArray<Moment *> *)GetAllMomentWithIdentifier:(NSInteger)userIdentifier{
    NSString *homePath = NSHomeDirectory();
    NSString *momentPath = [NSString stringWithFormat:@"%@/%ld/%@/%@",homePath,static_cast<long>(userIdentifier),@"Profile",@"moments.db"];
    WCTDatabase *momentDB = [[WCTDatabase alloc] initWithPath:momentPath];
    NSArray<Moment *> *allMoments = [momentDB getObjectsOfClass:Moment.class fromTable:@"MomentDB"];
    return allMoments;
}

@end
