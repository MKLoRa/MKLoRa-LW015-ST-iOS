//
//  MKAGBleFixController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGBleFixController.h"

#import "MKFilterBleFixProtocol.h"
#import "MKAGBleFixDataModel.h"

@implementation MKAGBleFixController

- (instancetype)init {
    MKAGBleFixDataModel *model = [[MKAGBleFixDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
