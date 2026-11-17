//
//  MKAGLoRaController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGLoRaController.h"

#import "MKAGLoRaPageModel.h"

#import "MKAGLoRaAppSettingController.h"
#import "MKAGLoRaSettingController.h"

@implementation MKAGLoRaController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGLoRaPageModel alloc] init];
    }
    return self;
}

#pragma mark - super method
- (void)leftButtonMethod {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_ag_popToRootViewControllerNotification" object:nil];
}

#pragma mark - Subclass Override

- (void)pushToLoRaSettingPage {
    MKAGLoRaSettingController *vc = [[MKAGLoRaSettingController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPage {
    MKAGLoRaAppSettingController *vc = [[MKAGLoRaAppSettingController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
