//
//  MKAGInterface.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAGInterface.h"

#import "MKBLEBaseSDKDefines.h"
#import "MKBLEBaseSDKAdopter.h"

#import "MKAGCentralManager.h"
#import "MKAGOperationID.h"
#import "MKAGOperation.h"
#import "CBPeripheral+MKAGAdd.h"
#import "MKAGSDKDataAdopter.h"

#define centralManager [MKAGCentralManager shared]
#define peripheral ([MKAGCentralManager shared].peripheral)

@implementation MKAGInterface

#pragma mark ****************************************Device Service Information************************************************

+ (void)ag_readDeviceModelWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addReadTaskWithTaskID:mk_ag_taskReadDeviceModelOperation
                           characteristic:peripheral.ag_deviceModel
                             successBlock:sucBlock
                             failureBlock:failedBlock];
}

+ (void)ag_readFirmwareWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addReadTaskWithTaskID:mk_ag_taskReadFirmwareOperation
                           characteristic:peripheral.ag_firmware
                             successBlock:sucBlock
                             failureBlock:failedBlock];
}

+ (void)ag_readHardwareWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addReadTaskWithTaskID:mk_ag_taskReadHardwareOperation
                           characteristic:peripheral.ag_hardware
                             successBlock:sucBlock
                             failureBlock:failedBlock];
}

+ (void)ag_readSoftwareWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addReadTaskWithTaskID:mk_ag_taskReadSoftwareOperation
                           characteristic:peripheral.ag_software
                             successBlock:sucBlock
                             failureBlock:failedBlock];
}

+ (void)ag_readManufacturerWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [centralManager addReadTaskWithTaskID:mk_ag_taskReadManufacturerOperation
                           characteristic:peripheral.ag_manufacturer
                             successBlock:sucBlock
                             failureBlock:failedBlock];
}

#pragma mark ****************************************System************************************************

+ (void)ag_readMacAddressWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMacAddressOperation
                     cmdFlag:@"0015"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTimeZoneWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTimeZoneOperation
                     cmdFlag:@"0021"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readHeartbeatIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadHeartbeatIntervalOperation
                     cmdFlag:@"0022"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readIndicatorSettingsWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadIndicatorSettingsOperation
                     cmdFlag:@"0023"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readHallPowerOffStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadHallPowerOffStatusOperation
                     cmdFlag:@"0025"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readShutdownPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadShutdownPayloadStatusOperation
                     cmdFlag:@"0026"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readThreeAxisWakeupConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadThreeAxisWakeupConditionsOperation
                     cmdFlag:@"0028"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readThreeAxisMotionParametersWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadThreeAxisMotionParametersOperation
                     cmdFlag:@"0029"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBatteryVoltageWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBatteryVoltageOperation
                     cmdFlag:@"0040"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readPCBAStatusWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadPCBAStatusOperation
                     cmdFlag:@"0041"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readSelftestStatusWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadSelftestStatusOperation
                     cmdFlag:@"0042"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark **************************************** Battery ************************************************

+ (void)ag_readBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBatteryInformationOperation
                     cmdFlag:@"0101"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLastCycleBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLastCycleBatteryInformationOperation
                     cmdFlag:@"0102"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readAllCycleBatteryInformationWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadAllCycleBatteryInformationOperation
                     cmdFlag:@"0103"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLowPowerPayloadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLowPowerPayloadStatusOperation
                     cmdFlag:@"0106"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLowPowerPayloadIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLowPowerPayloadIntervalOperation
                     cmdFlag:@"0107"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙相关参数************************************************

+ (void)ag_readConnectationNeedPasswordWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadConnectationNeedPasswordOperation
                     cmdFlag:@"0200"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readPasswordWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadPasswordOperation
                     cmdFlag:@"0201"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBroadcastTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBroadcastTimeoutOperation
                     cmdFlag:@"0202"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBeaconStatusOperation
                     cmdFlag:@"0203"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readAdvIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadAdvIntervalOperation
                     cmdFlag:@"0204"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTxPowerWithSucBlock:(void (^)(id returnData))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTxPowerOperation
                     cmdFlag:@"0205"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readDeviceNameWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadDeviceNameOperation
                     cmdFlag:@"0206"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************模式相关参数************************************************
+ (void)ag_readWorkModeWithSucBlock:(void (^)(id returnData))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadWorkModeOperation
                     cmdFlag:@"0300"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readStandbyModePositioningStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadStandbyModePositioningStrategyOperation
                     cmdFlag:@"0310"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readPeriodicModePositioningStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadPeriodicModePositioningStrategyOperation
                     cmdFlag:@"0320"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readPeriodicModeReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadPeriodicModeReportIntervalOperation
                     cmdFlag:@"0321"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTimingModePositioningStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTimingModePositioningStrategyOperation
                     cmdFlag:@"0330"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTimingModeReportingTimePointWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTimingModeReportingTimePointOperation
                     cmdFlag:@"0331"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeEventsNotifyEventOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                                  failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeEventsNotifyEventOnStartOperation
                     cmdFlag:@"0340"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeEventsFixOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeEventsFixOnStartOperation
                     cmdFlag:@"0341"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModePosStrategyOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModePosStrategyOnStartOperation
                     cmdFlag:@"0342"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeNumberOfFixOnStartWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeNumberOfFixOnStartOperation
                     cmdFlag:@"0343"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeEventsNotifyEventInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                                 failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeEventsNotifyEventInTripOperation
                     cmdFlag:@"0350"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeEventsFixInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeEventsFixInTripOperation
                     cmdFlag:@"0351"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModePosStrategyInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModePosStrategyInTripOperation
                     cmdFlag:@"0352"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeReportIntervalInTripWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeReportIntervalInTripOperation
                     cmdFlag:@"0353"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeEventsNotifyEventOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                                failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeEventsNotifyEventOnEndOperation
                     cmdFlag:@"0360"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeEventsFixOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeEventsFixOnEndOperation
                     cmdFlag:@"0361"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModePosStrategyOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModePosStrategyOnEndOperation
                     cmdFlag:@"0362"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeReportIntervalOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                             failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeReportIntervalOnEndOperation
                     cmdFlag:@"0363"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeNumberOfFixOnEndWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeNumberOfFixOnEndOperation
                     cmdFlag:@"0364"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeTripEndTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeTripEndTimeoutOperation
                     cmdFlag:@"0365"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readMotionModeEventsFixOnStationaryStateWithSucBlock:(void (^)(id returnData))sucBlock
                                                    failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadMotionModeEventsFixOnStationaryStateOperation
                     cmdFlag:@"0370"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readPosStrategyOnStationaryWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadPosStrategyOnStationaryOperation
                     cmdFlag:@"0371"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readReportIntervalOnStationaryWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadReportIntervalOnStationaryOperation
                     cmdFlag:@"0372"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTimeSegmentedModeStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTimeSegmentedModeStrategyOperation
                     cmdFlag:@"0380"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTimeSegmentedModeTimePeriodSettingWithSucBlock:(void (^)(id returnData))sucBlock
                                                  failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTimeSegmentedModeTimePeriodSettingOperation
                     cmdFlag:@"0381"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙扫描过滤参数************************************************

+ (void)ag_readRssiFilterValueWithSucBlock:(void (^)(id returnData))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadRssiFilterValueOperation
                     cmdFlag:@"0401"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterRelationshipOperation
                     cmdFlag:@"0402"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterTypeStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterTypeStatusOperation
                     cmdFlag:@"0403"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByMacPreciseMatchWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByMacPreciseMatchOperation
                     cmdFlag:@"0410"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByMacReverseFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByMacReverseFilterOperation
                     cmdFlag:@"0411"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterMACAddressListWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterMACAddressListOperation
                     cmdFlag:@"0412"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByAdvNamePreciseMatchWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByAdvNamePreciseMatchOperation
                     cmdFlag:@"0418"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByAdvNameReverseFilterWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByAdvNameReverseFilterOperation
                     cmdFlag:@"0419"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterAdvNameListWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = @"ee00041a00";
    [centralManager addTaskWithTaskID:mk_ag_taskReadFilterAdvNameListOperation
                       characteristic:peripheral.ag_custom
                          commandData:commandString
                         successBlock:^(id  _Nonnull returnData) {
        NSArray *advList = [MKAGSDKDataAdopter parseFilterAdvNameList:returnData[@"result"]];
        NSDictionary *resultDic = @{@"msg":@"success",
                                    @"code":@"1",
                                    @"result":@{
                                        @"nameList":advList,
                                    },
                                    };
        MKBLEBase_main_safe(^{
            if (sucBlock) {
                sucBlock(resultDic);
            }
        });
        
    } failureBlock:failedBlock];
}



+ (void)ag_readFilterByBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByBeaconStatusOperation
                     cmdFlag:@"0420"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByBeaconMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByBeaconMajorRangeOperation
                     cmdFlag:@"0421"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByBeaconMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByBeaconMinorRangeOperation
                     cmdFlag:@"0422"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByBeaconUUIDWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByBeaconUUIDOperation
                     cmdFlag:@"0423"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByUIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByUIDStatusOperation
                     cmdFlag:@"0428"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByUIDNamespaceIDWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByUIDNamespaceIDOperation
                     cmdFlag:@"0429"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByUIDInstanceIDWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByUIDInstanceIDOperation
                     cmdFlag:@"042a"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByURLStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByURLStatusOperation
                     cmdFlag:@"0430"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByURLContentWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByURLContentOperation
                     cmdFlag:@"0431"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByTLMStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByTLMStatusOperation
                     cmdFlag:@"0438"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByTLMVersionWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByTLMVersionOperation
                     cmdFlag:@"0439"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByBXPBeaconStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByBXPBeaconStatusOperation
                     cmdFlag:@"0440"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByBXPBeaconMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByBXPBeaconMajorRangeOperation
                     cmdFlag:@"0441"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByBXPBeaconMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByBXPBeaconMinorRangeOperation
                     cmdFlag:@"0442"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByBXPBeaconUUIDWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByBXPBeaconUUIDOperation
                     cmdFlag:@"0443"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBXPAccFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBXPAccFilterStatusOperation
                     cmdFlag:@"0450"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBXPTHFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBXPTHFilterStatusOperation
                     cmdFlag:@"0458"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByBXPDeviceInfoStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBXPDeviceInfoFilterStatusOperation
                     cmdFlag:@"0460"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBXPButtonFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBXPButtonFilterStatusOperation
                     cmdFlag:@"0468"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBXPButtonAlarmFilterStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBXPButtonAlarmFilterStatusOperation
                     cmdFlag:@"0469"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByBXPTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByBXPTagIDStatusOperation
                     cmdFlag:@"0470"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readPreciseMatchTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadPreciseMatchTagIDStatusOperation
                     cmdFlag:@"0471"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readReverseFilterTagIDStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadReverseFilterTagIDStatusOperation
                     cmdFlag:@"0472"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterBXPTagIDListWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterBXPTagIDListOperation
                     cmdFlag:@"0473"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterBXPTofStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterBXPTofStatusOperation
                     cmdFlag:@"0478"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterBXPTofMfgCodeListWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterBXPTofMfgCodeListOperation
                     cmdFlag:@"0479"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByPirStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                 failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByPirStatusOperation
                     cmdFlag:@"0480"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByPirDetectionStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByPirDetectionStatusOperation
                     cmdFlag:@"0481"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByPirSensorSensitivityWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByPirSensorSensitivityOperation
                     cmdFlag:@"0482"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByPirDoorStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByPirDoorStatusOperation
                     cmdFlag:@"0483"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByPirDelayResponseStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByPirDelayResponseStatusOperation
                     cmdFlag:@"0484"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByPirMajorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByPirMajorRangeOperation
                     cmdFlag:@"0485"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByPirMinorRangeWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByPirMinorRangeOperation
                     cmdFlag:@"0486"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByOtherStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByOtherStatusOperation
                     cmdFlag:@"04f8"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByOtherRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByOtherRelationshipOperation
                     cmdFlag:@"04f9"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readFilterByOtherConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadFilterByOtherConditionsOperation
                     cmdFlag:@"04fa"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark **************************************** LoRaWAN ************************************************

+ (void)ag_readLorawanNetworkStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanNetworkStatusOperation
                     cmdFlag:@"0500"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanRegionWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanRegionOperation
                     cmdFlag:@"0501"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanModemWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanModemOperation
                     cmdFlag:@"0502"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanDEVEUIWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanDEVEUIOperation
                     cmdFlag:@"0503"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanAPPEUIWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanAPPEUIOperation
                     cmdFlag:@"0504"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanAPPKEYWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanAPPKEYOperation
                     cmdFlag:@"0505"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanDEVADDRWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanDEVADDROperation
                     cmdFlag:@"0506"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanAPPSKEYWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanAPPSKEYOperation
                     cmdFlag:@"0507"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanNWKSKEYWithSucBlock:(void (^)(id returnData))sucBlock
                              failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanNWKSKEYOperation
                     cmdFlag:@"0508"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanADRACKLimitWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanADRACKLimitOperation
                     cmdFlag:@"050a"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanADRACKDelayWithSucBlock:(void (^)(id returnData))sucBlock
                                  failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanADRACKDelayOperation
                     cmdFlag:@"050b"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanCHWithSucBlock:(void (^)(id returnData))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanCHOperation
                     cmdFlag:@"0520"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanDRWithSucBlock:(void (^)(id returnData))sucBlock
                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanDROperation
                     cmdFlag:@"0521"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanUplinkStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanUplinkStrategyOperation
                     cmdFlag:@"0522"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanDutyCycleStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanDutyCycleStatusOperation
                     cmdFlag:@"0523"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanTimeSyncIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanDevTimeSyncIntervalOperation
                     cmdFlag:@"0540"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLorawanNetworkCheckIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLorawanNetworkCheckIntervalOperation
                     cmdFlag:@"0541"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readHeartbeatPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadHeartbeatPayloadDataOperation
                     cmdFlag:@"0551"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readLowPowerPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadLowPowerPayloadDataOperation
                     cmdFlag:@"0552"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readEventPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadEventPayloadDataOperation
                     cmdFlag:@"0554"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readPositioningPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadPositioningPayloadDataOperation
                     cmdFlag:@"0555"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readShockPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadShockPayloadDataOperation
                     cmdFlag:@"0557"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readManDownDetectionPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadManDownDetectionPayloadDataOperation
                     cmdFlag:@"0558"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readGPSLimitPayloadDataWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadGPSLimitPayloadDataOperation
                     cmdFlag:@"055b"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************辅助功能************************************************

+ (void)ag_readDownlinkPositioningStrategyWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError * error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadDownlinkPositioningStrategyOperation
                     cmdFlag:@"0600"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readShockDetectionStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadShockDetectionStatusOperation
                     cmdFlag:@"0610"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readShockThresholdsWithSucBlock:(void (^)(id returnData))sucBlock
                               failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadShockThresholdsOperation
                     cmdFlag:@"0611"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readShockDetectionReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadShockDetectionReportIntervalOperation
                     cmdFlag:@"0612"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readShockTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadShockTimeoutOperation
                     cmdFlag:@"0613"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readManDownDetectionWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadManDownDetectionOperation
                     cmdFlag:@"0620"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readIdleDetectionTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadIdleDetectionTimeoutOperation
                     cmdFlag:@"0621"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTiltDetectionStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTiltDetectionStatusOperation
                     cmdFlag:@"06a1"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readIdleDetectionSampleRateWithSucBlock:(void (^)(id returnData))sucBlock
                                       failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadIdleDetectionSampleRateOperation
                     cmdFlag:@"06a2"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTiltDelayTimeWithSucBlock:(void (^)(id returnData))sucBlock
                             failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTiltDelayTimeOperation
                     cmdFlag:@"06a3"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTiltDetectionJudgeTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTiltDetectionJudgeTimeoutOperation
                     cmdFlag:@"06a4"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTiltDetectionReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTiltDetectionReportIntervalOperation
                     cmdFlag:@"06a5"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readInitialXAxisWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadInitialXAxisOperation
                     cmdFlag:@"06a6"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readInitialYAxisWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadInitialYAxisOperation
                     cmdFlag:@"06a7"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readInitialZAxisWithSucBlock:(void (^)(id returnData))sucBlock
                            failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadInitialZAxisOperation
                     cmdFlag:@"06a8"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTiltAngleThresholdXWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTiltAngleThresholdXOperation
                     cmdFlag:@"06a9"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTiltAngleThresholdYWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTiltAngleThresholdYOperation
                     cmdFlag:@"06aa"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTiltAngleThresholdZWithSucBlock:(void (^)(id returnData))sucBlock
                                   failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTiltAngleThresholdZOperation
                     cmdFlag:@"06ab"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTiltAngleJudgeRelationshipWithSucBlock:(void (^)(id returnData))sucBlock
                                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTiltAngleJudgeRelationshipOperation
                     cmdFlag:@"06ac"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readTiltWakeupConditionsWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadTiltWakeupConditionsOperation
                     cmdFlag:@"06ad"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

#pragma mark ****************************************蓝牙定位参数************************************************
+ (void)ag_readOfflineFixStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadOfflineFixStatusOperation
                     cmdFlag:@"0800"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readGpsLimitUploadStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                    failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadGpsLimitUploadStatusOperation
                     cmdFlag:@"0801"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readOutdoorBLEReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadOutdoorBLEReportIntervalOperation
                     cmdFlag:@"0808"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readOutdoorGPSReportIntervalWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadOutdoorGPSReportIntervalOperation
                     cmdFlag:@"0809"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBluetoothFixMechanismWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBluetoothFixMechanismOperation
                     cmdFlag:@"0820"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBlePositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                     failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBlePositioningTimeoutOperation
                     cmdFlag:@"0821"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBlePositioningNumberOfMacWithSucBlock:(void (^)(id returnData))sucBlock
                                         failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBlePositioningNumberOfMacOperation
                     cmdFlag:@"0822"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readBeaconVoltageReportInBleFixWithSucBlock:(void (^)(id returnData))sucBlock
                                           failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadBeaconVoltageReportInBleFixOperation
                     cmdFlag:@"0823"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readGPSFixPositioningTimeoutWithSucBlock:(void (^)(id returnData))sucBlock
                                        failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadGPSFixPositioningTimeoutOperation
                     cmdFlag:@"0830"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}

+ (void)ag_readGPSFixPDOPWithSucBlock:(void (^)(id returnData))sucBlock
                          failedBlock:(void (^)(NSError *error))failedBlock {
    [self readDataWithTaskID:mk_ag_taskReadGPSFixPDOPOperation
                     cmdFlag:@"0831"
                    sucBlock:sucBlock
                 failedBlock:failedBlock];
}



#pragma mark - private method

+ (void)readDataWithTaskID:(mk_ag_taskOperationID)taskID
                   cmdFlag:(NSString *)flag
                  sucBlock:(void (^)(id returnData))sucBlock
               failedBlock:(void (^)(NSError *error))failedBlock {
    NSString *commandString = [NSString stringWithFormat:@"%@%@%@",@"ed00",flag,@"00"];
    [centralManager addTaskWithTaskID:taskID
                       characteristic:peripheral.ag_custom
                          commandData:commandString
                         successBlock:sucBlock
                         failureBlock:failedBlock];
}

@end
