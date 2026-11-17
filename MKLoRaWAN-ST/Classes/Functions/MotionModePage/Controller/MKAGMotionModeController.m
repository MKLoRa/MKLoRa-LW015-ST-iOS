//
//  MKAGMotionModeController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAGMotionModeController.h"

#import "MKAGMotionModeModel.h"

@implementation MKAGMotionModeController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGMotionModeModel alloc] init];
    }
    return self;
}

@end
