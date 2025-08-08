//
//  NewFriendViewController.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/7.
//

#import "NewFriendViewController.h"
#import "UserDelegate.h"
#import "CardViewController.h"

#define SCREEN_WIDTH UIScreen.mainScreen.bounds.size.width
#define SCREEN_HEIGHT UIScreen.mainScreen.bounds.size.height

@interface NewFriendViewController ()<UITextFieldDelegate>

@property(nonatomic, strong)UITextField* inputField;
@property(nonatomic, strong)UIButton* search;

@property(nonatomic, assign)NSInteger inputUserID;



@end

@implementation NewFriendViewController

- (void)viewDidLoad {
    [self.view addSubview:self.inputField];
    [self.view addSubview:self.search];
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

#pragma mark -- 懒加载

- (UITextField *)inputField{
    if(!_inputField){
        _inputField = [[UITextField alloc] initWithFrame:CGRectMake(40, 200, SCREEN_WIDTH-80, 50)];
        _inputField.placeholder = @"用户ID";
        _inputField.borderStyle = UITextBorderStyleRoundedRect;
        _inputField.autocapitalizationType = UITextAutocapitalizationTypeNone;
    }
    return _inputField;
}

- (UIButton *)search{
    if(!_search){
        _search = [[UIButton alloc] initWithFrame:CGRectMake(120, 300, SCREEN_WIDTH-240, 50)];
        _search.backgroundColor = [UIColor colorWithRed:90/255.0 green:195/255.0 blue:75/255.0 alpha:1];
        [_search setTitle:@"查询" forState:UIControlStateNormal];
        [_search setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _search.titleLabel.font = [UIFont systemFontOfSize:18];
        _search.layer.cornerRadius = 5;
        _search.layer.masksToBounds = YES;
        [_search addTarget:self action:@selector(searchClick) forControlEvents:UIControlEventTouchUpInside];
    }
    return _search;
}

#pragma mark -- 代理

- (void)textFieldDidEndEditing:(UITextField *)textField{
    NSInteger targetID = [self.inputField.text intValue];
    self.inputUserID = targetID;
}

- (void)searchClick{
    if([[UserDelegate sharedInstance] GetUserWithIdentifier:self.inputUserID]){
        CardViewController *card = [[CardViewController alloc] init];
        card.identifier = [self.inputField.text intValue];
        [self.navigationController pushViewController:card animated:YES];
    }else{
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"查询失败" message:@"该用户不存在" preferredStyle:UIAlertControllerStyleAlert];
        UIAlertAction* defaultAction = [UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault
           handler:^(UIAlertAction * action) {}];
        [alert addAction:defaultAction];
        [self presentViewController:alert animated:YES completion:nil];
        self.inputField.text = nil;
    }
}

@end
