//
//  CBPeripheral+MKAGAdd.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <CoreBluetooth/CoreBluetooth.h>

NS_ASSUME_NONNULL_BEGIN

@interface CBPeripheral (MKAGAdd)

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ag_manufacturer;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ag_deviceModel;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ag_seriesNumber;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ag_hardware;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ag_software;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ag_firmware;

#pragma mark - custom

/// W/N
@property (nonatomic, strong, readonly)CBCharacteristic *ag_password;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *ag_disconnectType;

/// W/N
@property (nonatomic, strong, readonly)CBCharacteristic *ag_custom;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *ag_log;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *ag_storageData;

- (void)ag_updateCharacterWithService:(CBService *)service;

- (void)ag_updateCurrentNotifySuccess:(CBCharacteristic *)characteristic;

- (BOOL)ag_connectSuccess;

- (void)ag_setNil;

@end

NS_ASSUME_NONNULL_END
