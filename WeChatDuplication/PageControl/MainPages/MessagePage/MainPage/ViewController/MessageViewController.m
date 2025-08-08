//
//  MessageViewController.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/7.
//

#import "MessageViewController.h"

#define SCREEN_WIDTH UIScreen.mainScreen.bounds.size.width
#define SCREEN_HEIGHT UIScreen.mainScreen.bounds.size.height

@interface MessageViewController ()<UITableViewDelegate, UITableViewDataSource>

@property(nonatomic, strong)UITableView *messageTableView;
@property(nonatomic, strong)SessionManager *sessionManager;
@property(nonatomic, strong)NSMutableArray<SessionList *> *sessionsArray;

@end

@implementation MessageViewController

- (void)viewDidLoad {
    [self.view addSubview:self.messageTableView];
    [self GetData];
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

#pragma mark -- 懒加载

- (UITableView *)messageTableView{
    if(_messageTableView){
        _messageTableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH, SCREEN_HEIGHT)];
        _messageTableView.backgroundColor = [UIColor clearColor];
        _messageTableView.dataSource = self;
        _messageTableView.delegate = self;
        [_messageTableView registerClass:MessageTableViewCell.class forCellReuseIdentifier:@"MessageCell"];
    }
}

#pragma mark -- 数据源

- (void)GetData{
    NSArray<SessionList *> *allSessions = [self.sessionManager GetAllSessions];
    for(SessionList *session in allSessions){
        [self.sessionsArray addObject:session];
        [self.messageTableView reloadData];
    }
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return [self.sessionManager GetAllSessions].count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    SessionList *model = self.sessionsArray[indexPath.row];
    MessageTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"MessageCell"];
    if(!cell){
        cell = [[MessageTableViewCell alloc] init];
    }
    cell.nameLabel.text = model.name;
    NSDate *now = [NSDate date];
    NSTimeZone *timeZone = [NSTimeZone systemTimeZone];
    NSInteger interval1 = [timeZone secondsFromGMTForDate:now];
    NSInteger interval2 = [timeZone secondsFromGMTForDate:model.lastActiveTime];
    double intervalTime = interval1 - interval2;
    NSDateFormatter* dateFormatter = [[NSDateFormatter alloc] init];
    if(intervalTime > 86400){
        [dateFormatter setDateFormat:@"MM月dd日"];
    }else{
        [dateFormatter setDateFormat:@"HH:mm"];
    }
    NSString *lastActiveTimeStr = [dateFormatter stringFromDate:model.lastActiveTime];
    cell.lastActiveTime.text = lastActiveTimeStr;
    if(model.avatarPath != nil){
        [cell.avatar setImage:[UIImage imageWithContentsOfFile:model.avatarPath]];
    }else{
        [cell.avatar setImage:[UIImage imageNamed:@"DefaultAvatar"]];
    }
    cell.lastMessage.text = [self.sessionManager GetAllMessageWithSessionIdentifier:model.identifier].firstObject.messageContent;
    return cell;
}

#pragma mark -- 代理

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return 70;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    //打开聊天页面
}

//左划删除实现

@end
