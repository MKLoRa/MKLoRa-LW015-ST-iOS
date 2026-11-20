//
//  MKAGOutdoorFixController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/5.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import "MKAGOutdoorFixController.h"

#import "MKAGOutdoorFixModel.h"

@implementation MKAGOutdoorFixController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGOutdoorFixModel alloc] init];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-ST", @"MKAGOutdoorFixController", @"ag_slotSaveIcon@2x.png") forState:UIControlStateNormal];
}

@end
