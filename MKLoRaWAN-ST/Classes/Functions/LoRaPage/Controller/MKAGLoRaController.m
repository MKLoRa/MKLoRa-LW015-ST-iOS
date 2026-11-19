//
//  MKAGLoRaController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGLoRaController.h"

#import "MKAGLoRaPageModel.h"

#import "MKLoRaApplicationController.h"

#import "MKAGLoRaAppSettingModel.h"
#import "MKLoRaSettingController.h"
#import "MKAGLoRaSettingModel.h"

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
    MKLoRaSettingController *vc = [[MKLoRaSettingController alloc] init];
    vc.protocol = [[MKAGLoRaSettingModel alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPage {
    MKLoRaApplicationController *vc = [[MKLoRaApplicationController alloc] init];
    vc.protocol = [[MKAGLoRaAppSettingModel alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
