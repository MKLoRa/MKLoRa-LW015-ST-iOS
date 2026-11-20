//
//  MKAGLCGpsFixController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGLCGpsFixController.h"

#import "MKAGLCGpsFixModel.h"

@implementation MKAGLCGpsFixController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGLCGpsFixModel alloc] init];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-ST", @"MKAGLCGpsFixController", @"ag_slotSaveIcon@2x.png") forState:UIControlStateNormal];
}

@end
