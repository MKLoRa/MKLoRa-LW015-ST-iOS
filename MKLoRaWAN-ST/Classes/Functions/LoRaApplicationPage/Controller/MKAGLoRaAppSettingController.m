//
//  MKAGLoRaAppSettingController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGLoRaAppSettingController.h"

#import "MKAGLoRaAppSettingModel.h"

#import "MKAGMessageTypeController.h"

@implementation MKAGLoRaAppSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGLoRaAppSettingModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (void)pushToMessageTypePage {
    MKAGMessageTypeController *vc = [[MKAGMessageTypeController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-ST", @"MKAGLoRaAppSettingController", @"ag_slotSaveIcon.png") forState:UIControlStateNormal];
}

@end
