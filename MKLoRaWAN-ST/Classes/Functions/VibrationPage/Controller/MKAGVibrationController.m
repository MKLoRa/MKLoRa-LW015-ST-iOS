//
//  MKAGVibrationController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAGVibrationController.h"

#import "MKAGVibrationDataModel.h"

@implementation MKAGVibrationController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGVibrationDataModel alloc] init];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-ST", @"MKAGVibrationController", @"ag_slotSaveIcon.png") forState:UIControlStateNormal];
}

@end
