//
//  MomentModel.m
//  WeChatDuplication
//
//  Created by Holeon on 2025/8/8.
//

#import "MomentModel.h"

@implementation MomentModel

- (void)GetAvatarPath{
    self.avatarPath = [[UserDelegate sharedInstance] GetAvatarPathWithUserName:self.name];
}

- (NSString *)DateFormate{
    NSDate *currentDate = [NSDate date];
    NSTimeZone *timeZone = [NSTimeZone systemTimeZone];
    NSInteger interval1 = [timeZone secondsFromGMTForDate:currentDate];
    NSInteger interval2 = [timeZone secondsFromGMTForDate:self.date];
    double interval = interval1 - interval2;
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    if(interval < 86400){
        [dateFormatter setDateFormat:@"HH:mm"];
    }else{
        [dateFormatter setDateFormat:@"MM月dd日"];
    }
    NSString *dateString = [dateFormatter stringFromDate:self.date];
    return dateString;
}



@end
