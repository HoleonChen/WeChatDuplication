//
//  MomentCellTableViewCell.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/8.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MomentCellTableViewCell : UITableViewCell

@property(nonatomic, strong)UIImageView *avatar;
@property(nonatomic, strong)UILabel *nameLabel;
@property(nonatomic, strong)UILabel *content;
@property(nonatomic, strong)UICollectionView *pictures;

@property(nonatomic, strong)NSInteger picNum;

@end

NS_ASSUME_NONNULL_END
