//
//  Target_LoRaWANAG_Module.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "Target_LoRaWANAG_Module.h"

#import "MKAGScanController.h"

#import "MKAGAboutController.h"

@implementation Target_LoRaWANAG_Module

/// 扫描页面
- (UIViewController *)Action_LoRaWANAG_Module_ScanController:(NSDictionary *)params {
    MKAGScanController *vc = [[MKAGScanController alloc] init];
    vc.deviceType = [params[@"deviceType"] integerValue];
    return vc;
}

/// 关于页面
- (UIViewController *)Action_LoRaWANAG_Module_AboutController:(NSDictionary *)params {
    return [[MKAGAboutController alloc] init];
}

@end
