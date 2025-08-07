//
//  MomentManager.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/6.
//

#import <Foundation/Foundation.h>
#import "Moment.h"
#import "UserDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface MomentManager : NSObject

- (void)MomentDBInitWithIdentifier:(NSInteger)userIdentifier;
- (void)MomentAdd:(Moment *)newMoment WithIdentifier:(NSInteger)userIdentifier;
- (void)MomentRemoveWithDate:(NSDate *)momentDate WithIdentifier:(NSInteger)userIdentifier;
- (NSArray<Moment *> *)GetAllMomentWithIdentifier:(NSInteger)userIdentifier;

@end

NS_ASSUME_NONNULL_END
