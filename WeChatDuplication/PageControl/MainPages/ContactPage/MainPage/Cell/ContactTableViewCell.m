//
//  ContactTableViewCell.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/7.
//

#import "ContactTableViewCell.h"

@implementation ContactTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if(self){
        self.backgroundColor = [UIColor whiteColor];
        [self.contentView addSubview:self.avatar];
        [self.contentView addSubview:self.nameLabel];
    }
    return self;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

#pragma mark -- 懒加载

- (UIImageView *)avatar{
    if(!_avatar){
        _avatar = [[UIImageView alloc] initWithFrame:CGRectMake(15, 10, 40, 40)];
        _avatar.layer.cornerRadius = 2;
        _avatar.layer.masksToBounds = YES;
    }
    return _avatar;
}

- (UILabel *)nameLabel{
    if(!_nameLabel){
        _nameLabel = [[UILabel alloc] initWithFrame:CGRectMake(67, 20, 300, 16)];
        _nameLabel.textColor = [UIColor blackColor];
        _nameLabel.font = [UIFont systemFontOfSize:20];
        _nameLabel.textAlignment = NSTextAlignmentLeft;
    }
    return _nameLabel;
}

@end
