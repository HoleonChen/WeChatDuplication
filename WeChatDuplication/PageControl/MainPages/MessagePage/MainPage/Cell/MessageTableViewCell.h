//
//  MessageTableViewCell.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/7.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MessageTableViewCell : UITableViewCell

@property(nonatomic, strong)UIImageView *avatar;
@property(nonatomic, strong)UILabel *nameLabel;
@property(nonatomic, strong)UILabel *lastMessage;
@property(nonatomic, strong)UILabel *lastActiveTime;

@end

NS_ASSUME_NONNULL_END
