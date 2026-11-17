//
//  MKAGManDownController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAGManDownController.h"

#import "MKAGManDownDataModel.h"

@implementation MKAGManDownController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGManDownDataModel alloc] init];
    }
    return self;
}

@end
