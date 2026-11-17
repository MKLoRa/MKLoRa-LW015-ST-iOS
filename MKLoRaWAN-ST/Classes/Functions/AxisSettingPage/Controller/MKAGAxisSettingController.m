//
//  MKAGAxisSettingController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAGAxisSettingController.h"

#import "MKAGAxisSettingDataModel.h"

@implementation MKAGAxisSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGAxisSettingDataModel alloc] init];
    }
    return self;
}

@end
