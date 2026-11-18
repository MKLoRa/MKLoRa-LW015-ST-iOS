//
//  MKAGDeviceInfoController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAGDeviceInfoController.h"

#import "MKAGDeviceInfoModel.h"

#import "MKLoRaUpdateController.h"
#import "MKAGUpdateModel.h"
#import "MKAGSelftestController.h"
#import "MKLoRaDebuggerController.h"
#import "MKAGDebuggerModel.h"
#import "MKAGBatteryConsumptionController.h"

@interface MKAGDeviceInfoController ()<UITableViewDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKAGDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGDeviceInfoModel alloc] init];
    }
    return self;
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1 && indexPath.row == 0) {
        //DFU
        MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
        MKAGUpdateModel *updateModel = [[MKAGUpdateModel alloc] init];
        vc.protocol = updateModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 5 && indexPath.row == 0) {
        //Battery Consumption Information
        MKAGBatteryConsumptionController *vc = [[MKAGBatteryConsumptionController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 6 && indexPath.row == 0) {
        //Debugger Mode
        MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
        MKAGDebuggerModel *debuggerModel = [[MKAGDebuggerModel alloc] init];
        debuggerModel.macAddress = self.protocol.macAddress;
        vc.protocol = debuggerModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - event method
- (void)handleTripleTap {
    MKAGSelftestController *vc = [[MKAGSelftestController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
