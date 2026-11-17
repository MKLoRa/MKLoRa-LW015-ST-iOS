//
//  MKAGStandbyModeModelController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKAGStandbyModeModelController.h"

#import "MKAGStandbyModeModel.h"

@implementation MKAGStandbyModeModelController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGStandbyModeModel alloc] init];
    }
    return self;
}

@end
