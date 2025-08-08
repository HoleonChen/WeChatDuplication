//
//  MomentCellTableViewCell.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/8.
//

#import "MomentCellTableViewCell.h"

@implementation MomentCellTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if(self){
        [self.contentView addSubview:self.avatar];
        [self.contentView addSubview:self.nameLabel];
        [self.contentView addSubview:self.content];
        if(self.picNum != 0){
            [self.contentView addSubview:self.pictures];
        }
    }
    return self;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
