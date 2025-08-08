//
//  MomentModel.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/8.
//

#import <Foundation/Foundation.h>
#import "UserDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface MomentModel : NSObject

@property(nonatomic, strong)NSString *avatarPath;
@property(nonatomic, strong)NSString *name;
@property(nonatomic, strong)NSString *content;
@property(nonatomic, strong)NSArray<NSString *> *picArray;
@property(nonatomic, strong)NSDate *date;

- (void)GetAvatarPath;
- (NSString *)DateFormate;

@end

NS_ASSUME_NONNULL_END
