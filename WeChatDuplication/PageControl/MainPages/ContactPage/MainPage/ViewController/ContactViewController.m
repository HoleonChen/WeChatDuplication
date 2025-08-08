//
//  ContactViewController.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/7.
//

#import "ContactViewController.h"
#import "CardViewController.h"

#define SCREEN_WIDTH UIScreen.mainScreen.bounds.size.width
#define SCREEN_HEIGHT UIScreen.mainScreen.bounds.size.height

@interface ContactViewController ()<UITableViewDelegate, UITableViewDataSource>

@end

@implementation ContactViewController

#pragma mark -- 活动周期

- (void)viewDidLoad{
    [self DataGet];
    self.contactManager = [[ContactManager alloc] init];
    [self.view addSubview:self.contactTableView];
}

#pragma mark -- 懒加载

- (UITableView *)contactTableView{
    if(!_contactTableView){
        _contactTableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH, SCREEN_HEIGHT)];
        _contactTableView.backgroundColor = [UIColor clearColor];
        _contactTableView.dataSource = self;
        _contactTableView.delegate = self;
        [_contactTableView registerClass:ContactTableViewCell.class forCellReuseIdentifier:@"ContactCell"];
    }
    return _contactTableView;
}

#pragma mark -- 数据源

- (void)DataGet{
    NSArray<Contact *> *allContact = [self.contactManager GetAllContactsWithIdentifier:[[UserDelegate sharedInstance] GetIdentifier]];
    for (Contact* contact in allContact) {
        ContactMainPageModel *contactModel = [[ContactMainPageModel alloc] init];
        contactModel.name = contact.userName;
        [contactModel LoadAvatarPath];
        [self.contactArray addObject:contactModel];
        [self.contactTableView reloadData];
    }
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    NSInteger currentUserID = [[UserDelegate sharedInstance] GetIdentifier];
    return [self.contactManager GetAllContactsWithIdentifier:currentUserID].count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    ContactMainPageModel *contactModel = self.contactArray[indexPath.row];
    ContactTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"ContactCell"];
    if(cell == nil){
        cell = [[ContactTableViewCell alloc] init];
    }
    cell.nameLabel.text = contactModel.name;
    if(contactModel.avatarPath != nil){
        [cell.avatar setImage:[UIImage imageWithContentsOfFile:contactModel.avatarPath]];
    }else{
        [cell.avatar setImage:[UIImage imageNamed:@"DefaultAvatar"]];
    }
}

#pragma mark -- 代理

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return 60;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    CardViewController *card = [[CardViewController alloc] init];
    ContactMainPageModel *model = self.contactArray[indexPath.row];
    card.identifier = model.identifier;
    [self.navigationController pushViewController:card animated:YES];
}

//左划删除实现


@end
