//
//  ContactViewController.h
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/7.
//

#import <UIKit/UIKit.h>
#import "ContactTableViewCell.h"
#import "ContactMainPageModel.h"
#import "ContactManager.h"
#import "UserDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface ContactViewController : UIViewController

@property(nonatomic, strong)UITableView* contactTableView;
@property(nonatomic, strong)ContactManager *contactManager;
@property(nonatomic, strong)NSMutableArray<ContactMainPageModel *> *contactArray;

@end

NS_ASSUME_NONNULL_END
