#pragma mark ****************************************Enumerate************************************************

#pragma mark - MKAGCentralManager

typedef NS_ENUM(NSInteger, mk_ag_centralConnectStatus) {
    mk_ag_centralConnectStatusUnknow,                                           //未知状态
    mk_ag_centralConnectStatusConnecting,                                       //正在连接
    mk_ag_centralConnectStatusConnected,                                        //连接成功
    mk_ag_centralConnectStatusConnectedFailed,                                  //连接失败
    mk_ag_centralConnectStatusDisconnect,
};

typedef NS_ENUM(NSInteger, mk_ag_centralManagerStatus) {
    mk_ag_centralManagerStatusUnable,                           //不可用
    mk_ag_centralManagerStatusEnable,                           //可用状态
};

typedef NS_ENUM(NSInteger, mk_ag_deviceMode) {
    mk_ag_deviceMode_standbyMode,         //Standby mode
    mk_ag_deviceMode_periodicMode,        //Periodic mode
    mk_ag_deviceMode_timingMode,          //Timing mode
    mk_ag_deviceMode_motionMode,          //Motion Mode
    mk_ag_deviceMode_timeSegmentedMode,   //Time-Segmented Mode
};

typedef NS_ENUM(NSInteger, mk_ag_positioningStrategy) {
    mk_ag_positioningStrategy_ble,      //BLE
    mk_ag_positioningStrategy_gps,      //GPS
    mk_ag_positioningStrategy_bleAndGps_1,  //BLE + GPS
    mk_ag_positioningStrategy_bleAndGps_2,  //BLE * GPS
    mk_ag_positioningStrategy_bleAndGps_3,  //BLE & GPS
};

typedef NS_ENUM(NSInteger, mk_ag_filterRelationship) {
    mk_ag_filterRelationship_null,
    mk_ag_filterRelationship_mac,
    mk_ag_filterRelationship_advName,
    mk_ag_filterRelationship_rawData,
    mk_ag_filterRelationship_advNameAndRawData,
    mk_ag_filterRelationship_macAndadvNameAndRawData,
    mk_ag_filterRelationship_advNameOrRawData,
};

typedef NS_ENUM(NSInteger, mk_ag_filterByTLMVersion) {
    mk_ag_filterByTLMVersion_null,             //Do not filter data.
    mk_ag_filterByTLMVersion_0,                //Unencrypted TLM data.
    mk_ag_filterByTLMVersion_1,                //Encrypted TLM data.
};

typedef NS_ENUM(NSInteger, mk_ag_filterByOther) {
    mk_ag_filterByOther_A,                 //Filter by A condition.
    mk_ag_filterByOther_AB,                //Filter by A & B condition.
    mk_ag_filterByOther_AOrB,              //Filter by A | B condition.
    mk_ag_filterByOther_ABC,               //Filter by A & B & C condition.
    mk_ag_filterByOther_ABOrC,             //Filter by (A & B) | C condition.
    mk_ag_filterByOther_AOrBOrC,           //Filter by A | B | C condition.
};

typedef NS_ENUM(NSInteger, mk_ag_dataFormat) {
    mk_ag_dataFormat_DAS,
    mk_ag_dataFormat_Customer,
};

typedef NS_ENUM(NSInteger, mk_ag_positioningSystem) {
    mk_ag_positioningSystem_GPS,
    mk_ag_positioningSystem_Beidou,
    mk_ag_positioningSystem_GPSAndBeidou
};

typedef NS_ENUM(NSInteger, mk_ag_loraWanRegion) {
    mk_ag_loraWanRegionAS923,
    mk_ag_loraWanRegionAU915,
    mk_ag_loraWanRegionEU868,
    mk_ag_loraWanRegionKR920,
    mk_ag_loraWanRegionIN865,
    mk_ag_loraWanRegionUS915,
    mk_ag_loraWanRegionRU864,
    mk_ag_loraWanRegionAS923_1,
    mk_ag_loraWanRegionAS923_2,
    mk_ag_loraWanRegionAS923_3,
    mk_ag_loraWanRegionAS923_4,
};

typedef NS_ENUM(NSInteger, mk_ag_loraWanModem) {
    mk_ag_loraWanModemABP,
    mk_ag_loraWanModemOTAA,
};

typedef NS_ENUM(NSInteger, mk_ag_loraWanMessageType) {
    mk_ag_loraWanUnconfirmMessage,          //Non-acknowledgement frame.
    mk_ag_loraWanConfirmMessage,            //Confirm the frame.
};

typedef NS_ENUM(NSInteger, mk_ag_txPower) {
    mk_ag_txPowerNeg46dBm,   // RadioTxPower: -46dBm  索引0
    mk_ag_txPowerNeg40dBm,   // -40dBm  索引1
    mk_ag_txPowerNeg28dBm,   // -28dBm  索引2
    mk_ag_txPowerNeg22dBm,   // -22dBm  索引3
    mk_ag_txPowerNeg20dBm,   // -20dBm  索引4
    mk_ag_txPowerNeg18dBm,   // -18dBm  索引5
    mk_ag_txPowerNeg16dBm,   // -16dBm  索引6
    mk_ag_txPowerNeg14dBm,   // -14dBm  索引7
    mk_ag_txPowerNeg12dBm,   // -12dBm  索引8
    mk_ag_txPowerNeg10dBm,   // -10dBm  索引9
    mk_ag_txPowerNeg9dBm,    // -9dBm   索引10
    mk_ag_txPowerNeg8dBm,    // -8dBm   索引11
    mk_ag_txPowerNeg7dBm,    // -7dBm   索引12
    mk_ag_txPowerNeg6dBm,    // -6dBm   索引13
    mk_ag_txPowerNeg5dBm,    // -5dBm   索引14
    mk_ag_txPowerNeg4dBm,    // -4dBm   索引15
    mk_ag_txPowerNeg3dBm,    // -3dBm   索引16
    mk_ag_txPowerNeg2dBm,    // -2dBm   索引17
    mk_ag_txPowerNeg1dBm,    // -1dBm   索引18
    mk_ag_txPower0dBm,       // 0dBm    索引19
    mk_ag_txPower1dBm,       // 1dBm    索引20
    mk_ag_txPower2dBm,       // 2dBm    索引21
    mk_ag_txPower3dBm,       // 3dBm    索引22
    mk_ag_txPower4dBm,       // 4dBm    索引23
    mk_ag_txPower5dBm,       // 5dBm    索引24
    mk_ag_txPower6dBm,       // 6dBm    索引25
    mk_ag_txPower7dBm,       // 7dBm    索引26
    mk_ag_txPower8dBm,       // 8dBm    索引27
};

typedef NS_ENUM(NSInteger, mk_ag_bluetoothFixMechanism) {
    mk_ag_bluetoothFixMechanism_timePriority,
    mk_ag_bluetoothFixMechanism_rssiPriority,
};

typedef NS_ENUM(NSInteger, mk_ag_detectionStatus) {
    mk_ag_detectionStatus_noMotionDetected,
    mk_ag_detectionStatus_motionDetected,
    mk_ag_detectionStatus_all
};

typedef NS_ENUM(NSInteger, mk_ag_sensorSensitivity) {
    mk_ag_sensorSensitivity_low,
    mk_ag_sensorSensitivity_medium,
    mk_ag_sensorSensitivity_high,
    mk_ag_sensorSensitivity_all
};

typedef NS_ENUM(NSInteger, mk_ag_doorStatus) {
    mk_ag_doorStatus_close,
    mk_ag_doorStatus_open,
    mk_ag_doorStatus_all
};

typedef NS_ENUM(NSInteger, mk_ag_delayResponseStatus) {
    mk_ag_delayResponseStatus_low,
    mk_ag_delayResponseStatus_medium,
    mk_ag_delayResponseStatus_high,
    mk_ag_delayResponseStatus_all
};

typedef NS_ENUM(NSInteger, mk_ag_idleDetectionSampleRate) {
    mk_ag_idleDetectionSampleRate_1Hz,
    mk_ag_idleDetectionSampleRate_10Hz,
    mk_ag_idleDetectionSampleRate_25Hz,
    mk_ag_idleDetectionSampleRate_50Hz,
    mk_ag_idleDetectionSampleRate_100Hz,
    mk_ag_idleDetectionSampleRate_200Hz,
    mk_ag_idleDetectionSampleRate_400Hz,
};

typedef NS_ENUM(NSInteger, mk_ag_tiltAngleJudgeRelationship) {
    mk_ag_tiltAngleJudgeRelationship_X,
    mk_ag_tiltAngleJudgeRelationship_Y,
    mk_ag_tiltAngleJudgeRelationship_Z,
    mk_ag_tiltAngleJudgeRelationship_XY,
    mk_ag_tiltAngleJudgeRelationship_XZ,
    mk_ag_tiltAngleJudgeRelationship_YZ,
    mk_ag_tiltAngleJudgeRelationship_XYZ,
    mk_ag_tiltAngleJudgeRelationship_XorY,
    mk_ag_tiltAngleJudgeRelationship_XorZ,
    mk_ag_tiltAngleJudgeRelationship_YorZ,
};

@protocol mk_ag_indicatorSettingsProtocol <NSObject>

@property (nonatomic, assign)BOOL DeviceState;
@property (nonatomic, assign)BOOL LowPower;
@property (nonatomic, assign)BOOL NetworkCheck;
@property (nonatomic, assign)BOOL Broadcast;
@property (nonatomic, assign)BOOL InFix;
@property (nonatomic, assign)BOOL FixSuccessful;
@property (nonatomic, assign)BOOL FailToFix;

@end

@protocol mk_ag_timingModeReportingTimePointProtocol <NSObject>

/// 0~23
@property (nonatomic, assign)NSInteger hour;

/// 0-59
@property (nonatomic, assign)NSInteger minuteGear;

@end

@protocol mk_ag_timeSegmentedModeTimePeriodSettingProtocol <NSObject>

/// 0~24
@property (nonatomic, assign)NSInteger startHour;

/// 0-59
@property (nonatomic, assign)NSInteger startMinuteGear;

/// 0~24
@property (nonatomic, assign)NSInteger endHour;

/// 0-59
@property (nonatomic, assign)NSInteger endMinuteGear;

/// Report Interval   30s - 86400s
@property (nonatomic, assign)NSInteger interval;

@end

@protocol mk_ag_BLEFilterRawDataProtocol <NSObject>

/// The currently filtered data type, refer to the definition of different Bluetooth data types by the International Bluetooth Organization, 1 byte of hexadecimal data
@property (nonatomic, copy)NSString *dataType;

/// Data location to start filtering.
@property (nonatomic, assign)NSInteger minIndex;

/// Data location to end filtering.
@property (nonatomic, assign)NSInteger maxIndex;

/// The currently filtered content. If minIndex==0,maxIndex must be 0.The data length should be maxIndex-minIndex, if maxIndex=0&&minIndex==0, the item length is not checked whether it meets the requirements.MAX length:29 Bytes
@property (nonatomic, copy)NSString *rawData;

@end

#pragma mark ****************************************Delegate************************************************

@protocol mk_ag_centralManagerScanDelegate <NSObject>

/// Scan to new device.
/// @param deviceModel device
/*
 @{
 @"rssi":@(-55),
 @"peripheral":peripheral,
 @"deviceName":@"LW008-MT",
 
 @"deviceType":@"00",           //@"00":LR1110  @"10":L76
 @"txPower":@(-55),             //dBm
 @"deviceState":@"0",           //0 (Standby Mode), 1 (Timing Mode), 2 (Periodic Mode), 3 (Motion Mode)
 @"lowPower":@(lowPower),       //Whether the device is in a low battery state.
 @"needPassword":@(YES),
 @"idle":@(NO),               //Whether the device is idle.
 @"move":@(YES),               //Whether there is any movement from the last lora payload to the current broadcast moment (for example, 0 means no movement, 1 means movement).
 @"voltage":@"3.333",           //V
 @"macAddress":@"AA:BB:CC:DD:EE:FF",
 @"connectable":advDic[CBAdvertisementDataIsConnectable],
 }
 */
- (void)mk_ag_receiveDevice:(NSDictionary *)deviceModel;

@optional

/// Starts scanning equipment.
- (void)mk_ag_startScan;

/// Stops scanning equipment.
- (void)mk_ag_stopScan;

@end

@protocol mk_ag_storageDataDelegate <NSObject>

- (void)mk_ag_receiveStorageData:(NSString *)content;

@end


@protocol mk_ag_centralManagerLogDelegate <NSObject>

- (void)mk_ag_receiveLog:(NSString *)deviceLog;

@end
