//
//  MKAGLoRaSettingController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGLoRaSettingController.h"

#import "MKAGLoRaSettingModel.h"

@implementation MKAGLoRaSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGLoRaSettingModel alloc] init];
    }
    return self;
}

@end
