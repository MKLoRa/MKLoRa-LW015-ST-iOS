//
//  MKAGBleSettingsModel.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKLoRaBleSettingsPageProtocol.h"

@class UIViewController;

NS_ASSUME_NONNULL_BEGIN

@interface MKAGBleSettingsModel : NSObject <MKLoRaBleSettingsPageProtocol>

@property (nonatomic, copy)NSString *advName;

/*
 0,   //RadioTxPower:-46dBm
 1,   //-40dBm
 2,   //-28dBm
 3,   //-22dBm
 4,   //-20dBm
 5,   //-18dBm
 6,   //-16dBm
 7,   //-14dBm
 8,   //-12dBm
 9,   //-10dBm
 10,  //-9dBm
 11,  //-8dBm
 12,  //-7dBm
 13,  //-6dBm
 14,  //-5dBm
 15,  //-4dBm
 16,  //-3dBm
 17,  //-2dBm
 18,  //-1dBm
 19,  //0dBm
 20,  //1dBm
 21,  //2dBm
 22,  //3dBm
 23,  //4dBm
 24,  //5dBm
 25,  //6dBm
 26,  //7dBm
 27,  //8dBm
 */
@property (nonatomic, assign) NSInteger txPower;

@property (nonatomic, copy)NSString *interval;

@property (nonatomic, assign)BOOL beaconMode;

@property (nonatomic, copy)NSString *timeout;

@property (nonatomic, assign)BOOL needPassword;

/// Change Password 弹窗所需的控制器（weak 持有）
@property (nonatomic, weak)UIViewController *settingsController;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
