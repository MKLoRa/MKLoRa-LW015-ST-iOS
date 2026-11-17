//
//  MKAGBleSettingsController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2022/6/11.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAGBleSettingsController.h"

#import "MKAGBleSettingsModel.h"

@implementation MKAGBleSettingsController

- (instancetype)init {
    if (self = [super init]) {
        MKAGBleSettingsModel *model = [[MKAGBleSettingsModel alloc] init];
        model.settingsController = self;
        self.protocol = model;
    }
    return self;
}

@end
