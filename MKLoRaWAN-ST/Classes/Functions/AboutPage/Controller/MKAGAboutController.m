//
//  MKAGAboutController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGAboutController.h"

#import "MKMacroDefines.h"

#import "MKAGAboutModel.h"

@implementation MKAGAboutController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGAboutModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (UIImage *)aboutIconImage {
    return LOADICON(@"MKLoRaWAN-ST", @"MKAGAboutController", @"ag_aboutIcon.png");
}

- (UIImage *)bottomIconImage {
    return LOADICON(@"MKLoRaWAN-ST", @"MKAGAboutController", @"ag_aboutBottomIcon.png");
}

@end
