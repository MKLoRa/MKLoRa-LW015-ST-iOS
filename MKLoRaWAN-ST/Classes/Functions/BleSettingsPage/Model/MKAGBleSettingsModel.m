//
//  MKAGBleSettingsModel.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGBleSettingsModel.h"

#import "MKMacroDefines.h"

#import "MKAlertView.h"
#import "MKHudManager.h"
#import "MKPickerView.h"
#import "MKTextFieldCell.h"
#import "UIView+MKAdd.h"

#import "MKAGConnectModel.h"

#import "MKAGInterface.h"
#import "MKAGInterface+MKAGConfig.h"

@interface MKAGBleSettingsModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@property (nonatomic, copy)NSString *passwordAsciiStr;

@property (nonatomic, copy)NSString *confirmAsciiStr;

@end

@implementation MKAGBleSettingsModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readAdvName]) {
            [self operationFailedBlockWithMsg:@"Read Device Name Error" block:failedBlock];
            return;
        }
        if (![self readBroadcastTimeout]) {
            [self operationFailedBlockWithMsg:@"Read Broadcast Timeout Error" block:failedBlock];
            return;
        }
        if (![self readNeedPassword]) {
            [self operationFailedBlockWithMsg:@"Read Need Password Error" block:failedBlock];
            return;
        }
        if (![self readTxPower]) {
            [self operationFailedBlockWithMsg:@"Read Tx Power Error" block:failedBlock];
            return;
        }
        if (![self readAdvInterval]) {
            [self operationFailedBlockWithMsg:@"Read Adv Interval Error" block:failedBlock];
            return;
        }
        if (![self readBeaconMode]) {
            [self operationFailedBlockWithMsg:@"Read Beacon Mode Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configAdvName]) {
            [self operationFailedBlockWithMsg:@"Config Device Name Error" block:failedBlock];
            return;
        }
        if (![self configBroadcastTimeout]) {
            [self operationFailedBlockWithMsg:@"Config Broadcast Timeout Error" block:failedBlock];
            return;
        }
        if (![self configNeedPassword]) {
            [self operationFailedBlockWithMsg:@"Config Need Password Error" block:failedBlock];
            return;
        }
        if (![self configTxPower]) {
            [self operationFailedBlockWithMsg:@"Config Tx Power Error" block:failedBlock];
            return;
        }
        if (![self configAdvInterval]) {
            [self operationFailedBlockWithMsg:@"Config Adv Interval Error" block:failedBlock];
            return;
        }
        if (![self configBeaconMode]) {
            [self operationFailedBlockWithMsg:@"Config Beacon Mode Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interfae
- (BOOL)readAdvName {
    __block BOOL success = NO;
    [MKAGInterface ag_readDeviceNameWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.advName = returnData[@"result"][@"deviceName"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAdvName {
    __block BOOL success = NO;
    [MKAGInterface ag_configDeviceName:self.advName sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBroadcastTimeout {
    __block BOOL success = NO;
    [MKAGInterface ag_readBroadcastTimeoutWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.timeout = returnData[@"result"][@"timeout"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBroadcastTimeout {
    __block BOOL success = NO;
    [MKAGInterface ag_configBroadcastTimeout:[self.timeout integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNeedPassword {
    __block BOOL success = NO;
    [MKAGInterface ag_readConnectationNeedPasswordWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.needPassword = [returnData[@"result"][@"need"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNeedPassword {
    __block BOOL success = NO;
    [MKAGInterface ag_configNeedPassword:self.needPassword sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTxPower {
    __block BOOL success = NO;
    [MKAGInterface ag_readTxPowerWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.txPower = [self fetchTxPowerValueString:returnData[@"result"][@"txPower"]];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTxPower {
    __block BOOL success = NO;
    [MKAGInterface ag_configTxPower:self.txPower sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readAdvInterval {
    __block BOOL success = NO;
    [MKAGInterface ag_readAdvIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.interval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configAdvInterval {
    __block BOOL success = NO;
    [MKAGInterface ag_configAdvInterval:[self.interval integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBeaconMode {
    __block BOOL success = NO;
    [MKAGInterface ag_readBeaconStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.beaconMode = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBeaconMode {
    __block BOOL success = NO;
    [MKAGInterface ag_configBeaconStatus:self.beaconMode sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - MKLoRaBleSettingsPageProtocol
- (BOOL)hasLoginPassword {
    return [MKAGConnectModel shared].hasPassword;
}

- (void)bleSettingsPageDidSelectChangePassword {
    [self configPassword];
}

- (void)bleSettingsPageDidSelectTxPowerWithCompletion:(void (^)(void))completion {
    NSArray *list = [self txPowerValues];
    NSInteger row = self.txPower;
    if (row < 0) row = 0;
    if (row >= (NSInteger)list.count) row = (NSInteger)list.count - 1;
    MKPickerView *pickView = [[MKPickerView alloc] init];
    [pickView showPickViewWithDataList:list selectedRow:row block:^(NSInteger currentRow) {
        self.txPower = currentRow;
        if (completion) {
            completion();
        }
    }];
}

- (NSString *)bleSettingsPage_txPowerDisplayString {
    NSArray *txPowerValues = [self txPowerValues];
    if (self.txPower >= 0 && self.txPower < txPowerValues.count) {
        return txPowerValues[self.txPower];
    }
    return @"0dBm";
}

#pragma mark - Private method

- (NSArray<NSString *> *)txPowerValues {
    return @[
        @"-46dBm", @"-40dBm", @"-28dBm", @"-22dBm", @"-20dBm", @"-18dBm",
        @"-16dBm", @"-14dBm", @"-12dBm", @"-10dBm", @"-9dBm", @"-8dBm",
        @"-7dBm", @"-6dBm", @"-5dBm", @"-4dBm", @"-3dBm", @"-2dBm",
        @"-1dBm", @"0dBm", @"1dBm", @"2dBm", @"3dBm", @"4dBm",
        @"5dBm", @"6dBm", @"7dBm", @"8dBm"
    ];
}

#pragma mark - 设置密码
- (void)configPassword {
    @weakify(self);
    MKAlertViewAction *cancelAction = [[MKAlertViewAction alloc] initWithTitle:@"Cancel" handler:^{
    }];
    
    MKAlertViewAction *confirmAction = [[MKAlertViewAction alloc] initWithTitle:@"OK" handler:^{
        @strongify(self);
        [self setPasswordToDevice];
    }];
    MKAlertViewTextField *passwordField = [[MKAlertViewTextField alloc] initWithTextValue:@""
                                                                              placeholder:@"Enter new password"
                                                                            textFieldType:mk_normal
                                                                                maxLength:8
                                                                                  handler:^(NSString * _Nonnull text) {
        @strongify(self);
        self.passwordAsciiStr = text;
    }];
    
    MKAlertViewTextField *confirmField = [[MKAlertViewTextField alloc] initWithTextValue:@""
                                                                             placeholder:@"Enter new password again"
                                                                           textFieldType:mk_normal
                                                                               maxLength:8
                                                                                 handler:^(NSString * _Nonnull text) {
        @strongify(self);
        self.confirmAsciiStr = text;
    }];
    
    NSString *msg = @"Note:The password should be 8 characters.";
    MKAlertView *alertView = [[MKAlertView alloc] init];
    [alertView addAction:cancelAction];
    [alertView addAction:confirmAction];
    [alertView addTextField:passwordField];
    [alertView addTextField:confirmField];
    [alertView showAlertWithTitle:@"Change Password" message:msg notificationName:@"mk_ag_needDismissAlert"];
}

- (void)setPasswordToDevice {
    NSString *password = self.passwordAsciiStr;
    NSString *confirmpassword = self.confirmAsciiStr;
    if (!ValidStr(password) || !ValidStr(confirmpassword) || password.length != 8 || confirmpassword.length != 8) {
        [self.settingsController.view showCentralToast:@"The password should be 8 characters.Please try again."];
        return;
    }
    if (![password isEqualToString:confirmpassword]) {
        [self.settingsController.view showCentralToast:@"Password do not match! Please try again."];
        return;
    }
    [[MKHudManager share] showHUDWithTitle:@"Setting..."
                                     inView:self.settingsController.view
                              isPenetration:NO];
    [MKAGInterface ag_configPassword:password sucBlock:^{
        [[MKHudManager share] hide];
        [self.settingsController.view showCentralToast:@"Success"];
    } failedBlock:^(NSError * _Nonnull error) {
        [[MKHudManager share] hide];
        [self.settingsController.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"BleSettingsParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (self.advName.length > 16) {
        return NO;
    }
    if (!ValidStr(self.timeout) || [self.timeout integerValue] < 1 || [self.timeout integerValue] > 60) {
        return NO;
    }
    if (!ValidStr(self.interval) || [self.interval integerValue] < 1 || [self.interval integerValue] > 100) {
        return NO;
    }
    return YES;
}

- (NSInteger)fetchTxPowerValueString:(NSString *)txPower {
    if ([txPower isEqualToString:@"-46dBm"]) {
        return 0;
    }
    if ([txPower isEqualToString:@"-40dBm"]) {
        return 1;
    }
    if ([txPower isEqualToString:@"-28dBm"]) {
        return 2;
    }
    if ([txPower isEqualToString:@"-22dBm"]) {
        return 3;
    }
    if ([txPower isEqualToString:@"-20dBm"]) {
        return 4;
    }
    if ([txPower isEqualToString:@"-18dBm"]) {
        return 5;
    }
    if ([txPower isEqualToString:@"-16dBm"]) {
        return 6;
    }
    if ([txPower isEqualToString:@"-14dBm"]) {
        return 7;
    }
    if ([txPower isEqualToString:@"-12dBm"]) {
        return 8;
    }
    if ([txPower isEqualToString:@"-10dBm"]) {
        return 9;
    }
    if ([txPower isEqualToString:@"-9dBm"]) {
        return 10;
    }
    if ([txPower isEqualToString:@"-8dBm"]) {
        return 11;
    }
    if ([txPower isEqualToString:@"-7dBm"]) {
        return 12;
    }
    if ([txPower isEqualToString:@"-6dBm"]) {
        return 13;
    }
    if ([txPower isEqualToString:@"-5dBm"]) {
        return 14;
    }
    if ([txPower isEqualToString:@"-4dBm"]) {
        return 15;
    }
    if ([txPower isEqualToString:@"-3dBm"]) {
        return 16;
    }
    if ([txPower isEqualToString:@"-2dBm"]) {
        return 17;
    }
    if ([txPower isEqualToString:@"-1dBm"]) {
        return 18;
    }
    if ([txPower isEqualToString:@"0dBm"]) {
        return 19;
    }
    if ([txPower isEqualToString:@"1dBm"]) {
        return 20;
    }
    if ([txPower isEqualToString:@"2dBm"]) {
        return 21;
    }
    if ([txPower isEqualToString:@"3dBm"]) {
        return 22;
    }
    if ([txPower isEqualToString:@"4dBm"]) {
        return 23;
    }
    if ([txPower isEqualToString:@"5dBm"]) {
        return 24;
    }
    if ([txPower isEqualToString:@"6dBm"]) {
        return 25;
    }
    if ([txPower isEqualToString:@"7dBm"]) {
        return 26;
    }
    if ([txPower isEqualToString:@"8dBm"]) {
        return 27;
    }
    
    return 19; // 默认返回0dBm（索引19）
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("BleSettingsQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
