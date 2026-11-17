//
//  MKAGTimingModeController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAGTimingModeController.h"

#import "MKAGTimingModeModel.h"

@implementation MKAGTimingModeController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGTimingModeModel alloc] init];
    }
    return self;
}

@end
