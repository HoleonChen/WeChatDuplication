//
//  MessageTableViewCell.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/7.
//

#import "MessageTableViewCell.h"

@implementation MessageTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if(self){
        [self.contentView addSubview:self.nameLabel];
        [self.contentView addSubview:self.avatar];
        [self.contentView addSubview:self.lastMessage];
        [self.contentView addSubview:self.lastActiveTime];
    }
    return self;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

#pragma mark -- 懒加载

- (UIImageView *)avatar{
    if(_avatar){
        _avatar = [[UIImageView alloc] initWithFrame:CGRectMake(16, 10, 48, 48)];
        _avatar.layer.cornerRadius = 2;
        _avatar.layer.masksToBounds = YES;
    }
    return _avatar;
}

- (UILabel *)nameLabel{
    if(_nameLabel){
        _nameLabel = [[UILabel alloc] initWithFrame:CGRectMake(76, 12, 300, 15)];
        _nameLabel.font = [UIFont systemFontOfSize:20];
        _nameLabel.textColor = [UIColor whiteColor];
        _nameLabel.textAlignment = NSTextAlignmentLeft;
    }
    return _nameLabel;
}

- (UILabel *)lastMessage{
    if(_lastMessage){
        _lastMessage = [[UILabel alloc] initWithFrame:CGRectMake(76, 37, 400, 15)];
        _lastMessage.font = [UIFont systemFontOfSize:12];
        _lastMessage.textColor = [UIColor lightTextColor];
        _lastMessage.textAlignment = NSTextAlignmentLeft;
    }
    return _lastMessage;
}

- (UILabel *)lastActiveTime{
    if(_lastActiveTime){
        _lastActiveTime = [[UILabel alloc] initWithFrame:CGRectMake(332, 12, 45, 15)];
        _lastActiveTime.font = [UIFont systemFontOfSize:8];
        _lastActiveTime.textColor = [UIColor lightTextColor];
        _lastMessage.textAlignment = NSTextAlignmentLeft;
    }
    return _lastActiveTime;
}

@end
