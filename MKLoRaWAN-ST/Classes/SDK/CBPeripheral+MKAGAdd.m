//
//  CBPeripheral+MKAGAdd.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "CBPeripheral+MKAGAdd.h"

#import <objc/runtime.h>

static const char *ag_manufacturerKey = "ag_manufacturerKey";
static const char *ag_seriesNumberKey = "ag_seriesNumberKey";
static const char *ag_deviceModelKey = "ag_deviceModelKey";
static const char *ag_hardwareKey = "ag_hardwareKey";
static const char *ag_softwareKey = "ag_softwareKey";
static const char *ag_firmwareKey = "ag_firmwareKey";

static const char *ag_passwordKey = "ag_passwordKey";
static const char *ag_disconnectTypeKey = "ag_disconnectTypeKey";
static const char *ag_customKey = "ag_customKey";
static const char *ag_storageDataKey = "ag_storageDataKey";
static const char *ag_logKey = "ag_logKey";

static const char *ag_passwordNotifySuccessKey = "ag_passwordNotifySuccessKey";
static const char *ag_disconnectTypeNotifySuccessKey = "ag_disconnectTypeNotifySuccessKey";
static const char *ag_customNotifySuccessKey = "ag_customNotifySuccessKey";

@implementation CBPeripheral (MKAGAdd)

- (void)ag_updateCharacterWithService:(CBService *)service {
    NSArray *characteristicList = service.characteristics;
    if ([service.UUID isEqual:[CBUUID UUIDWithString:@"180A"]]) {
        //设备信息
        for (CBCharacteristic *characteristic in characteristicList) {
            if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A24"]]) {
                objc_setAssociatedObject(self, &ag_deviceModelKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A25"]]) {
                objc_setAssociatedObject(self, &ag_seriesNumberKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A26"]]) {
                objc_setAssociatedObject(self, &ag_firmwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A27"]]) {
                objc_setAssociatedObject(self, &ag_hardwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A28"]]) {
                objc_setAssociatedObject(self, &ag_softwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A29"]]) {
                objc_setAssociatedObject(self, &ag_manufacturerKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
        }
        return;
    }
    if ([service.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
        //自定义
        for (CBCharacteristic *characteristic in characteristicList) {
            if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
                objc_setAssociatedObject(self, &ag_passwordKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA01"]]) {
                objc_setAssociatedObject(self, &ag_disconnectTypeKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA02"]]) {
                objc_setAssociatedObject(self, &ag_customKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA04"]]) {
                objc_setAssociatedObject(self, &ag_logKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA05"]]) {
                objc_setAssociatedObject(self, &ag_storageDataKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
        }
        return;
    }
}

- (void)ag_updateCurrentNotifySuccess:(CBCharacteristic *)characteristic {
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
        objc_setAssociatedObject(self, &ag_passwordNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA01"]]) {
        objc_setAssociatedObject(self, &ag_disconnectTypeNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA02"]]) {
        objc_setAssociatedObject(self, &ag_customNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
}

- (BOOL)ag_connectSuccess {
    if (![objc_getAssociatedObject(self, &ag_customNotifySuccessKey) boolValue] || ![objc_getAssociatedObject(self, &ag_passwordNotifySuccessKey) boolValue] || ![objc_getAssociatedObject(self, &ag_disconnectTypeNotifySuccessKey) boolValue]) {
        return NO;
    }
    if (!self.ag_manufacturer || !self.ag_deviceModel || !self.ag_hardware || !self.ag_software || !self.ag_firmware) {
        return NO;
    }
    if (!self.ag_password || !self.ag_disconnectType || !self.ag_custom || !self.ag_storageData || !self.ag_log) {
        return NO;
    }
    return YES;
}

- (void)ag_setNil {
    objc_setAssociatedObject(self, &ag_manufacturerKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_seriesNumberKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_deviceModelKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_hardwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_softwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_firmwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    objc_setAssociatedObject(self, &ag_passwordKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_disconnectTypeKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_customKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_storageDataKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_logKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    objc_setAssociatedObject(self, &ag_passwordNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_disconnectTypeNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ag_customNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

#pragma mark - getter

- (CBCharacteristic *)ag_manufacturer {
    return objc_getAssociatedObject(self, &ag_manufacturerKey);
}

- (CBCharacteristic *)ag_seriesNumber {
    return objc_getAssociatedObject(self, &ag_seriesNumberKey);
}

- (CBCharacteristic *)ag_deviceModel {
    return objc_getAssociatedObject(self, &ag_deviceModelKey);
}

- (CBCharacteristic *)ag_hardware {
    return objc_getAssociatedObject(self, &ag_hardwareKey);
}

- (CBCharacteristic *)ag_software {
    return objc_getAssociatedObject(self, &ag_softwareKey);
}

- (CBCharacteristic *)ag_firmware {
    return objc_getAssociatedObject(self, &ag_firmwareKey);
}

- (CBCharacteristic *)ag_password {
    return objc_getAssociatedObject(self, &ag_passwordKey);
}

- (CBCharacteristic *)ag_disconnectType {
    return objc_getAssociatedObject(self, &ag_disconnectTypeKey);
}

- (CBCharacteristic *)ag_custom {
    return objc_getAssociatedObject(self, &ag_customKey);
}

- (CBCharacteristic *)ag_storageData {
    return objc_getAssociatedObject(self, &ag_storageDataKey);
}

- (CBCharacteristic *)ag_log {
    return objc_getAssociatedObject(self, &ag_logKey);
}

@end
