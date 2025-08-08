//
//  CardViewController.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/7.
//

#import "CardViewController.h"
#import "UserDelegate.h"
#import "UserProfile.h"
#import "UserDataBaseManager.h"
#import "ContactManager.h"
#import "SessionManager.h"

#define SCREEN_WIDTH UIScreen.mainScreen.bounds.size.width
#define SCREEN_HEIGHT UIScreen.mainScreen.bounds.size.height

@interface CardViewController ()

@property(nonatomic, strong)UIImageView *avatar;
@property(nonatomic, strong)UILabel *nameLabel;
@property(nonatomic, strong)UILabel *identifierLabel;
@property(nonatomic, strong)UIButton *addButton;
@property(nonatomic, strong)UIButton *chatButton;
@property(nonatomic, strong)UIButton *deleteButton;

@property(nonatomic, assign)NSInteger selfId;
@property(nonatomic, assign)BOOL isFriend;

@property(nonatomic, strong)UserDataBaseManager *userDBManager;
@property(nonatomic, strong)ContactManager *contactManager;
@property(nonatomic, strong)SessionManager *sessionManager;
@property(nonatomic, strong)Contact *contact;

@end

@implementation CardViewController

- (void)viewDidLoad {
    [self.view addSubview:self.avatar];
    [self.view addSubview:self.nameLabel];
    [self.view addSubview:self.identifierLabel];
    self.contactManager = [[ContactManager alloc] init];
    self.userDBManager = [[UserDataBaseManager alloc] init];
    self.selfId = [[UserDelegate sharedInstance] GetIdentifier];
    self.contact = [[Contact alloc] init];
    self.contact.userIdentifier = self.identifier;
    self.contact.userName = [_userDBManager DatabaseGetWithUserID:self.identifier].userName;
    if([[UserDelegate sharedInstance] GetAvatarPathWithIdentifier:self.identifier]){
        self.contact.avatarPath = [[UserDelegate sharedInstance] GetAvatarPathWithIdentifier:self.identifier];
    }
    NSInteger selfId = [[UserDelegate sharedInstance] GetIdentifier];
    self.isFriend = [self.contactManager isUserExist:self.identifier Withidentifier:selfId];
    if(_isFriend){
        [self.view addSubview:self.chatButton];
        [self.view addSubview:self.deleteButton];
    }else{
        [self.view addSubview:self.addButton];
    }
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

#pragma mark -- 懒加载

- (UIImageView *)avatar{
    if(!_avatar){
        _avatar = [[UIImageView alloc] initWithFrame:CGRectMake(24, 120, 64, 64)];
        if(self.contact.avatarPath){
            [_avatar setImage:[UIImage imageWithContentsOfFile:self.contact.avatarPath]];
        }else{
            [_avatar setImage:[UIImage imageNamed:@"DefaultAvatar"]];
        }
        _avatar.layer.cornerRadius = 3;
        _avatar.layer.masksToBounds = YES;
    }
}

- (UILabel *)nameLabel{
    if(!_nameLabel){
        _nameLabel = [[UILabel alloc] initWithFrame:CGRectMake(100, 120, 300, 40)];
        _nameLabel.text = self.contact.userName;
        _nameLabel.font = [UIFont systemFontOfSize:25];
        _nameLabel.textColor = [UIColor blackColor];
        _nameLabel.textAlignment = NSTextAlignmentLeft;
        _nameLabel.backgroundColor = [UIColor clearColor];
    }
    return _nameLabel;
}

- (UILabel *)identifierLabel{
    if(!_identifierLabel){
        _identifierLabel = [[UILabel alloc] initWithFrame:CGRectMake(100, 170, 300, 20)];
        _identifierLabel.text = [NSString stringWithFormat:@"用户ID：%ld",self.identifier];
        _identifierLabel.font = [UIFont systemFontOfSize:8];
        _identifierLabel.textColor = [UIColor lightTextColor];
        _identifierLabel.textAlignment = NSTextAlignmentLeft;
        _nameLabel.backgroundColor = [UIColor clearColor];
    }
}

- (UIButton *)addButton{
    if(!_addButton) {
        _addButton = [[UIButton alloc] initWithFrame:CGRectMake(SCREEN_WIDTH-120, 180, 100, 30)];
        [_addButton setTitle:@"+ 加好友" forState:UIControlStateNormal];
        [_addButton setTitleColor:[UIColor colorWithRed:90/255.0 green:195/255.0 blue:75/255.0 alpha:1] forState:UIControlStateNormal];
        _addButton.titleLabel.font = [UIFont systemFontOfSize:14];
    }
    return _addButton;
}

- (UIButton *)chatButton{
    if(!_chatButton) {
        _chatButton = [[UIButton alloc] initWithFrame:CGRectMake(SCREEN_WIDTH-120, 180, 100, 30)];
        [_chatButton setTitle:@"聊天" forState:UIControlStateNormal];
        [_chatButton setTitleColor:[UIColor colorWithRed:90/255.0 green:195/255.0 blue:75/255.0 alpha:1] forState:UIControlStateNormal];
        _chatButton.titleLabel.font = [UIFont systemFontOfSize:14];
    }
    return _chatButton;
}

- (UIButton *)deleteButton{
    if(!_deleteButton) {
        _deleteButton = [[UIButton alloc] initWithFrame:CGRectMake(SCREEN_WIDTH-120, 240, 100, 30)];
        [_deleteButton setTitle:@"聊天" forState:UIControlStateNormal];
        [_deleteButton setTitleColor:[UIColor redColor] forState:UIControlStateNormal];
        _deleteButton.titleLabel.font = [UIFont systemFontOfSize:14];
    }
    return _deleteButton;
}

#pragma mark -- 代理

- (void)addClick{
    [self.contactManager ContactAdd:self.contact WithIdentifier:self.selfId];
    SessionList *newSession = [self.sessionManager CreateSessionWithIdentifier:self.identifier WithName:self.nameLabel.text];
    [self.sessionManager SessionAdd:newSession];
    MessageList *newMessageList = self.sessionManager NewMessageWithIdentifier:<#(NSInteger)#> WithMessage:<#(nonnull NSString *)#> WithSessionIdentifier:<#(NSInteger)#>
    self.isFriend = true;
}

- (void)deleteClick{
    [self.contactManager RemoveContactWithIdentifier:self.identifier WithUserIdentifier:self.selfId];
    self.isFriend = false;
}

- (void)chatClick{
    //打开对应聊天页面
}

@end
