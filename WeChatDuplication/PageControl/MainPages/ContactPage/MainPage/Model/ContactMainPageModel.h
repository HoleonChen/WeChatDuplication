//
//  ContactMainPageModel.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/7.
//

#import <Foundation/Foundation.h>
#import "UserDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface ContactMainPageModel : NSObject

@property(nonatomic, strong)UserDelegate *contactObjectDelegate;
@property(nonatomic, strong)NSString *name;
@property(nonatomic, strong)NSString *avatarPath;
@property(nonatomic, strong)NSInteger identifier;

- (void)LoadAvatarPath;

@end

NS_ASSUME_NONNULL_END
