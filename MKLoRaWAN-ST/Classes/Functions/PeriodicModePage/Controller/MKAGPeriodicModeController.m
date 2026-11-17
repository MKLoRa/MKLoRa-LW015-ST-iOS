//
//  MKAGPeriodicModeController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAGPeriodicModeController.h"

#import "MKAGPeriodicModeModel.h"

@implementation MKAGPeriodicModeController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGPeriodicModeModel alloc] init];
    }
    return self;
}

@end
