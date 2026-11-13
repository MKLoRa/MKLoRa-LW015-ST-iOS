//
//  MKAGFilterByRawDataController.m
//  MKLoRaWAN-AG_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGFilterByRawDataController.h"

#import "MKFilterByRawDataProtocol.h"
#import "MKAGFilterByRawDataModel.h"

@implementation MKAGFilterByRawDataController

- (instancetype)init {
    MKAGFilterByRawDataModel *model = [[MKAGFilterByRawDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
