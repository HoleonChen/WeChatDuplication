#import "SignInVC.h"
#import "UserDataBaseManager.h"
#import "UserModel.h"
#import "SignUpVC.h"
#import "AppDelegate.h" // 导入AppDelegate
#import "UserDelegate.h" // 导入用户管理单例

#define SCREEN_WIDTH UIScreen.mainScreen.bounds.size.width
#define SCREEN_HEIGHT UIScreen.mainScreen.bounds.size.height

@interface SignInVC ()<UITextFieldDelegate>

@property(nonatomic, strong) UILabel *signInTitle;
@property(nonatomic, strong) UITextField *userNameTextField;
@property(nonatomic, strong) UITextField *passWordTextField;
@property(nonatomic, strong) UIButton *signInButton;
@property(nonatomic, strong) UIButton *signUpPageButton;
@property(nonatomic, strong) UserModel *user;
@property(nonatomic, assign) NSInteger state;
@property(nonatomic, strong) UserDataBaseManager *userDB;

@end

@implementation SignInVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    
    self.state = 0;
    self.user = [[UserModel alloc] init];
    self.userDB = [[UserDataBaseManager alloc] init];
    
    [self setupUI];
    [self setupActions];
}

- (void)setupUI {
    [self.view addSubview:self.signInTitle];
    [self.view addSubview:self.userNameTextField];
    [self.view addSubview:self.passWordTextField];
    [self.view addSubview:self.signInButton];
    [self.view addSubview:self.signUpPageButton];
}

- (void)setupActions {
    // 添加按钮点击事件
    [self.signInButton addTarget:self action:@selector(signInClick) forControlEvents:UIControlEventTouchUpInside];
    [self.signUpPageButton addTarget:self action:@selector(signUpPageClick) forControlEvents:UIControlEventTouchUpInside];
    
    // 设置文本代理
    self.userNameTextField.delegate = self;
    self.passWordTextField.delegate = self;
}

#pragma mark -- UI 组件懒加载

- (UILabel *)signInTitle {
    if(!_signInTitle) {
        _signInTitle = [[UILabel alloc] initWithFrame:CGRectMake(SCREEN_WIDTH/2-50, 150, 100, 50)];
        _signInTitle.text = @"登录";
        _signInTitle.font = [UIFont boldSystemFontOfSize:30];
        _signInTitle.textAlignment = NSTextAlignmentCenter;
    }
    return _signInTitle;
}

- (UITextField *)userNameTextField {
    if(!_userNameTextField) {
        _userNameTextField = [[UITextField alloc] initWithFrame:CGRectMake(40, 250, SCREEN_WIDTH-80, 40)];
        _userNameTextField.placeholder = @"用户名";
        _userNameTextField.borderStyle = UITextBorderStyleRoundedRect;
        _userNameTextField.autocapitalizationType = UITextAutocapitalizationTypeNone;
    }
    return _userNameTextField;
}

- (UITextField *)passWordTextField {
    if(!_passWordTextField) {
        _passWordTextField = [[UITextField alloc] initWithFrame:CGRectMake(40, 320, SCREEN_WIDTH-80, 40)];
        _passWordTextField.placeholder = @"密码";
        _passWordTextField.secureTextEntry = YES;
        _passWordTextField.borderStyle = UITextBorderStyleRoundedRect;
    }
    return _passWordTextField;
}

- (UIButton *)signInButton {
    if(!_signInButton) {
        _signInButton = [[UIButton alloc] initWithFrame:CGRectMake(50, 420, SCREEN_WIDTH-100, 50)];
        _signInButton.backgroundColor = [UIColor colorWithRed:90/255.0 green:195/255.0 blue:75/255.0 alpha:1];
        [_signInButton setTitle:@"登录" forState:UIControlStateNormal];
        [_signInButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _signInButton.titleLabel.font = [UIFont systemFontOfSize:18];
        _signInButton.layer.cornerRadius = 5;
        _signInButton.layer.masksToBounds = YES;
        [_signInButton addTarget:self action:@selector(signInClick) forControlEvents:UIControlEventTouchUpInside];
    }
    return _signInButton;
}

- (UIButton *)signUpPageButton {
    if(!_signUpPageButton) {
        _signUpPageButton = [[UIButton alloc] initWithFrame:CGRectMake(SCREEN_WIDTH-120, SCREEN_HEIGHT-80, 100, 30)];
        [_signUpPageButton setTitle:@"注册账号" forState:UIControlStateNormal];
        [_signUpPageButton setTitleColor:[UIColor colorWithRed:90/255.0 green:195/255.0 blue:75/255.0 alpha:1] forState:UIControlStateNormal];
        _signUpPageButton.titleLabel.font = [UIFont systemFontOfSize:14];
        [_signUpPageButton addTarget:self action:@selector(signUpPageClick) forControlEvents:UIControlEventTouchUpInside];
    }
    return _signUpPageButton;
}

#pragma mark -- 按钮事件处理

- (void)signInClick {
    // 获取输入的用户名和密码
    NSString *username = self.userNameTextField.text;
    NSString *password = self.passWordTextField.text;
    
    // 验证输入
    if (username.length == 0 || password.length == 0) {
        [self showAlertWithTitle:@"输入错误" message:@"用户名和密码不能为空"];
        return;
    }
    
    // 从数据库获取用户信息
    UserModel *storedUser = [self.userDB DatabaseGetWithUserName:username];
    
    // 验证密码
    if (storedUser && [storedUser.passWord isEqualToString:password]) {
        // 登录成功
        
        // 1. 更新用户状态 (使用UserDelegate)
        [[UserDelegate sharedInstance] SignInWithIdentifier:storedUser.identifier];
        
        // 2. 保存登录状态
        [[NSUserDefaults standardUserDefaults] setBool:YES forKey:@"isLoggedIn"];
        [[NSUserDefaults standardUserDefaults] setInteger:storedUser.identifier forKey:@"currentUserId"];
        [[NSUserDefaults standardUserDefaults] synchronize];
        
        // 3. 切换到主界面
        AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
        [appDelegate switchToMainInterface];
        
    } else {
        // 登录失败
        [self showAlertWithTitle:@"登录失败" message:@"用户名或密码错误"];
    }
}

- (void)signUpPageClick {
    SignUpVC *signUpPage = [[SignUpVC alloc] init];
    [self.navigationController pushViewController:signUpPage animated:YES];
}

#pragma mark -- UITextFieldDelegate

- (void)textFieldDidEndEditing:(UITextField *)textField {
    // 更新用户模型
    self.user.userName = self.userNameTextField.text;
    self.user.passWord = self.passWordTextField.text;
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    if (textField == self.userNameTextField) {
        [self.passWordTextField becomeFirstResponder];
    } else if (textField == self.passWordTextField) {
        [textField resignFirstResponder];
        [self signInClick]; // 回车键触发登录
    }
    return YES;
}

#pragma mark -- 辅助方法

- (void)showAlertWithTitle:(NSString *)title message:(NSString *)message {
    UIAlertController* alert = [UIAlertController alertControllerWithTitle:title
                                                                   message:message
                                                            preferredStyle:UIAlertControllerStyleAlert];
    
    UIAlertAction* defaultAction = [UIAlertAction actionWithTitle:@"确定"
                                                            style:UIAlertActionStyleDefault
                                                          handler:nil];
    
    [alert addAction:defaultAction];
    [self presentViewController:alert animated:YES completion:nil];
}

@end
