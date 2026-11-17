//
//  Target_LoRaWANAG_Module.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "Target_LoRaWANAG_Module.h"

#import "MKAGScanController.h"

#import "MKLoRaAboutController.h"

#import "MKAGAboutModel.h"

@implementation Target_LoRaWANAG_Module

/// 扫描页面
- (UIViewController *)Action_LoRaWANAG_Module_ScanController:(NSDictionary *)params {
    return [[MKAGScanController alloc] init];
}

/// 关于页面
- (UIViewController *)Action_LoRaWANAG_Module_AboutController:(NSDictionary *)params {
    MKLoRaAboutController *vc = [[MKLoRaAboutController alloc] init];
    vc.protocol = [[MKAGAboutModel alloc] init];
    return vc;
}

@end
