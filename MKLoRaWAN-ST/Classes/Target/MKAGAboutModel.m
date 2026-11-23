//
//  MKAGAboutModel.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKAGAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW015-ST";
        self.appVersionLabel = @"APP Version:1.0.1";
        self.firmwareLabel = @"FW Version:V1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-ST", @"MKAGAboutModel", @"ag_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-ST", @"MKAGAboutModel", @"ag_aboutBottomIcon.png");
}

@end
