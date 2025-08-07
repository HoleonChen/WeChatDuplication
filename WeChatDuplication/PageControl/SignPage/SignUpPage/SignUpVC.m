//
//  SignUpVC.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/7/26.
//

//
//  SignUpVC.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/7/26.
//

#import "SignUpVC.h"
#import "UserModel.h"
#import "UserDataBaseManager.h"
#import "UserDelegate.h"

#define SCREEN_WIDTH UIScreen.mainScreen.bounds.size.width
#define SCREEN_HEIGHT UIScreen.mainScreen.bounds.size.height

@interface SignUpVC () <UITextFieldDelegate>

@property(nonatomic, strong) UILabel* signUpTitle;
@property(nonatomic, strong) UITextField* userNameTextField;
@property(nonatomic, strong) UITextField* passWordTextField;
@property(nonatomic, strong) UITextField* passWordConfirmTextField;
@property(nonatomic, strong) UIButton* signUpButton;
@property(nonatomic, strong) UIButton* backButton;
@property(nonatomic, strong) UserModel* user;
@property(nonatomic, strong) UserDataBaseManager* userDB;

@end

@implementation SignUpVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    
    // 初始化
    self.user = [[UserModel alloc] init];
    self.userDB = [[UserDataBaseManager alloc] init];
    
    // 设置导航栏
    [self setupNavigationBar];
    
    // 添加UI组件
    [self.view addSubview:self.signUpTitle];
    [self.view addSubview:self.userNameTextField];
    [self.view addSubview:self.passWordTextField];
    [self.view addSubview:self.passWordConfirmTextField];
    [self.view addSubview:self.signUpButton];
    
    // 添加按钮事件
    [self.signUpButton addTarget:self action:@selector(signUpClick) forControlEvents:UIControlEventTouchUpInside];
    
    // 添加点击手势收起键盘
    UITapGestureRecognizer *tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissKeyboard)];
    [self.view addGestureRecognizer:tapGesture];
}

- (void)setupNavigationBar {
    self.navigationItem.title = @"注册账号";
    
    // 自定义返回按钮
    self.backButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.backButton setTitle:@"返回" forState:UIControlStateNormal];
    [self.backButton setTitleColor:[UIColor colorWithRed:90/255.0 green:195/255.0 blue:75/255.0 alpha:1.0] forState:UIControlStateNormal];
    [self.backButton addTarget:self action:@selector(backButtonTapped) forControlEvents:UIControlEventTouchUpInside];
    self.backButton.frame = CGRectMake(0, 0, 60, 30);
    
    UIBarButtonItem *backItem = [[UIBarButtonItem alloc] initWithCustomView:self.backButton];
    self.navigationItem.leftBarButtonItem = backItem;
}

#pragma mark -- 懒加载

- (UILabel *)signUpTitle {
    if(!_signUpTitle) {
        _signUpTitle = [[UILabel alloc] initWithFrame:CGRectMake(SCREEN_WIDTH/2-50, 120, 100, 50)];
        _signUpTitle.text = @"注册";
        _signUpTitle.font = [UIFont boldSystemFontOfSize:30];
        _signUpTitle.textAlignment = NSTextAlignmentCenter;
    }
    return _signUpTitle;
}

- (UITextField *)userNameTextField {
    if(!_userNameTextField) {
        _userNameTextField = [[UITextField alloc] initWithFrame:CGRectMake(40, 200, SCREEN_WIDTH-80, 50)];
        _userNameTextField.placeholder = @"用户名";
        _userNameTextField.borderStyle = UITextBorderStyleRoundedRect;
        _userNameTextField.autocapitalizationType = UITextAutocapitalizationTypeNone;
        _userNameTextField.delegate = self;
    }
    return _userNameTextField;
}

- (UITextField *)passWordTextField {
    if(!_passWordTextField) {
        _passWordTextField = [[UITextField alloc] initWithFrame:CGRectMake(40, 270, SCREEN_WIDTH-80, 50)];
        _passWordTextField.placeholder = @"密码";
        _passWordTextField.secureTextEntry = YES;
        _passWordTextField.borderStyle = UITextBorderStyleRoundedRect;
        _passWordTextField.delegate = self;
    }
    return _passWordTextField;
}

- (UITextField *)passWordConfirmTextField {
    if(!_passWordConfirmTextField) {
        _passWordConfirmTextField = [[UITextField alloc] initWithFrame:CGRectMake(40, 340, SCREEN_WIDTH-80, 50)];
        _passWordConfirmTextField.placeholder = @"确认密码";
        _passWordConfirmTextField.secureTextEntry = YES;
        _passWordConfirmTextField.borderStyle = UITextBorderStyleRoundedRect;
        _passWordConfirmTextField.delegate = self;
    }
    return _passWordConfirmTextField;
}

- (UIButton *)signUpButton {
    if(!_signUpButton) {
        _signUpButton = [[UIButton alloc] initWithFrame:CGRectMake(50, 420, SCREEN_WIDTH-100, 50)];
        _signUpButton.backgroundColor = [UIColor colorWithRed:90/255.0 green:195/255.0 blue:75/255.0 alpha:1.0];
        [_signUpButton setTitle:@"注册" forState:UIControlStateNormal];
        [_signUpButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _signUpButton.titleLabel.font = [UIFont systemFontOfSize:18];
        _signUpButton.layer.cornerRadius = 5;
        _signUpButton.layer.masksToBounds = YES;
    }
    return _signUpButton;
}

#pragma mark -- 事件处理

- (void)signUpClick {
    // 获取输入内容
    NSString *username = self.userNameTextField.text;
    NSString *password = self.passWordTextField.text;
    NSString *confirmPassword = self.passWordConfirmTextField.text;
    
    // 验证输入
    if (username.length == 0 || password.length == 0 || confirmPassword.length == 0) {
        [self showAlertWithTitle:@"输入错误" message:@"所有字段不能为空"];
        return;
    }
    
    if (![password isEqualToString:confirmPassword]) {
        [self showAlertWithTitle:@"密码错误" message:@"两次输入的密码不一致"];
        return;
    }
    
    // 检查用户名是否已存在
    if ([self.userDB DatabaseGetWithUserName:username]) {
        [self showAlertWithTitle:@"注册失败" message:@"用户名已存在"];
        return;
    }
    
    // 创建用户模型
    self.user.userName = username;
    self.user.passWord = password;
    self.user.identifier = (arc4random() % 1000000) + 10000; // 生成更随机的ID
    
    // 保存用户到数据库
    if ([self.userDB DatabaseInsert:self.user]) {
        [self showAlertWithTitle:@"注册成功" message:@"请返回登录页面登录" completion:^{
            [self.navigationController popViewControllerAnimated:YES];
        }];
    } else {
        [self showAlertWithTitle:@"注册失败" message:@"数据库保存失败，请重试"];
    }
}

- (void)backButtonTapped {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)dismissKeyboard {
    [self.view endEditing:YES];
}

#pragma mark -- UITextFieldDelegate

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    if (textField == self.userNameTextField) {
        [self.passWordTextField becomeFirstResponder];
    } else if (textField == self.passWordTextField) {
        [self.passWordConfirmTextField becomeFirstResponder];
    } else {
        [textField resignFirstResponder];
    }
    return YES;
}

#pragma mark -- 辅助方法

- (void)showAlertWithTitle:(NSString *)title message:(NSString *)message {
    [self showAlertWithTitle:title message:message completion:nil];
}

- (void)showAlertWithTitle:(NSString *)title message:(NSString *)message completion:(void (^)(void))completion {
    UIAlertController* alert = [UIAlertController alertControllerWithTitle:title
                                                                   message:message
                                                            preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction* defaultAction = [UIAlertAction actionWithTitle:@"确定"
                                                            style:UIAlertActionStyleDefault
                                                          handler:^(UIAlertAction * action) {
        if (completion) {
            completion();
        }
    }];
    
    [alert addAction:defaultAction];
    [self presentViewController:alert animated:YES completion:nil];
}

@end
