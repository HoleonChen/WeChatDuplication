//
//  ContactMainPageModel.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/7.
//

#import "ContactMainPageModel.h"

@implementation ContactMainPageModel

- (void)LoadAvatarPath{
    self.avatarPath = [self.contactObjectDelegate GetAvatarPathWithUserName:self.name];
}

@end
