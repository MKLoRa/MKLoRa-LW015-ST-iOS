
typedef NS_ENUM(NSInteger, mk_ag_taskOperationID) {
    mk_ag_defaultTaskOperationID,
    
#pragma mark - Read
    mk_ag_taskReadDeviceModelOperation,        //读取产品型号
    mk_ag_taskReadFirmwareOperation,           //读取固件版本
    mk_ag_taskReadHardwareOperation,           //读取硬件类型
    mk_ag_taskReadSoftwareOperation,           //读取软件版本
    mk_ag_taskReadManufacturerOperation,       //读取厂商信息
    mk_ag_taskReadDeviceTypeOperation,         //读取产品类型
    
#pragma mark - 系统参数读取
    mk_ag_taskReadMacAddressOperation,              //读取mac地址
    mk_ag_taskReadTimeZoneOperation,            //读取时区
    mk_ag_taskReadHeartbeatIntervalOperation,   //读取设备心跳间隔
    mk_ag_taskReadIndicatorSettingsOperation,   //读取指示灯开关状态
    mk_ag_taskReadHallPowerOffStatusOperation,      //读取霍尔关机功能
    mk_ag_taskReadShutdownPayloadStatusOperation,   //读取关机信息上报状态
    mk_ag_taskReadThreeAxisWakeupConditionsOperation,       //读取三轴唤醒条件
    mk_ag_taskReadThreeAxisMotionParametersOperation,       //读取运动检测判断条件
    mk_ag_taskReadBatteryVoltageOperation,          //读取电池电量
    mk_ag_taskReadPCBAStatusOperation,              //读取产测状态
    mk_ag_taskReadSelftestStatusOperation,          //读取自检故障原因
    
    
#pragma mark - 电池管理参数
    mk_ag_taskReadBatteryInformationOperation,      //读取电池电量消耗
    mk_ag_taskReadLastCycleBatteryInformationOperation, //读取上一周期电池电量消耗
    mk_ag_taskReadAllCycleBatteryInformationOperation,  //读取所有周期电池电量消耗
    mk_ag_taskReadLowPowerPayloadStatusOperation,   //读取低电触发心跳开关状态
    mk_ag_taskReadLowPowerPayloadIntervalOperation,     //读取低电状态下低电信息包上报间隔
    
#pragma mark - 蓝牙参数读取
    mk_ag_taskReadConnectationNeedPasswordOperation,    //读取连接是否需要密码
    mk_ag_taskReadPasswordOperation,                    //读取连接密码
    mk_ag_taskReadBroadcastTimeoutOperation,            //读取蓝牙广播超时时间
    mk_ag_taskReadBeaconStatusOperation,                //读取Beacon模式开关
    mk_ag_taskReadAdvIntervalOperation,                 //读取广播间隔
    mk_ag_taskReadTxPowerOperation,                     //读取蓝牙TX Power
    mk_ag_taskReadDeviceNameOperation,                  //读取广播名称
    
    
    
#pragma mark - 模式相关参数读取
    mk_ag_taskReadWorkModeOperation,            //读取工作模式
    mk_ag_taskReadStandbyModePositioningStrategyOperation,          //读取待机模式定位策略
    mk_ag_taskReadPeriodicModePositioningStrategyOperation,         //读取定期模式定位策略
    mk_ag_taskReadPeriodicModeReportIntervalOperation,              //读取定期模式上报间隔
    mk_ag_taskReadTimingModePositioningStrategyOperation,           //读取定时模式定位策略
    mk_ag_taskReadTimingModeReportingTimePointOperation,            //读取定时模式时间点
    mk_ag_taskReadMotionModeEventsNotifyEventOnStartOperation,      //读取运动模式-运动开始事件信息开关
    mk_ag_taskReadMotionModeEventsFixOnStartOperation,              //读取运动模式-运动开始定位开关
    mk_ag_taskReadMotionModePosStrategyOnStartOperation,            //读取运动开始定位策略
    mk_ag_taskReadMotionModeNumberOfFixOnStartOperation,            //读取运动开始定位上报次数
    mk_ag_taskReadMotionModeEventsNotifyEventInTripOperation,       //读取运动模式-运动中事件信息开关
    mk_ag_taskReadMotionModeEventsFixInTripOperation,               //读取运动模式-运动中定位开关
    mk_ag_taskReadMotionModePosStrategyInTripOperation,             //读取运动中定位策略
    mk_ag_taskReadMotionModeReportIntervalInTripOperation,          //读取运动中定位间隔
    mk_ag_taskReadMotionModeEventsNotifyEventOnEndOperation,      //读取运动模式-运动结束事件信息开关
    mk_ag_taskReadMotionModeEventsFixOnEndOperation,              //读取运动模式-运动结束定位开关
    mk_ag_taskReadMotionModePosStrategyOnEndOperation,              //读取运动结束定位策略
    mk_ag_taskReadMotionModeReportIntervalOnEndOperation,           //读取运动结束定位间隔
    mk_ag_taskReadMotionModeNumberOfFixOnEndOperation,              //读取运动结束定位次数
    mk_ag_taskReadMotionModeTripEndTimeoutOperation,                //读取运动结束判断时间
    mk_ag_taskReadMotionModeEventsFixOnStationaryStateOperation,    //读取运动模式-静止定位开关
    mk_ag_taskReadPosStrategyOnStationaryOperation,                 //读取运动静止状态定位策略
    mk_ag_taskReadReportIntervalOnStationaryOperation,              //读取运动禁止状态上报间隔
    mk_ag_taskReadTimeSegmentedModeStrategyOperation,               //读取定时+定期模式-定位策略
    mk_ag_taskReadTimeSegmentedModeTimePeriodSettingOperation,      //读取定时+定期模式-定时时间段
    
    
#pragma mark - 蓝牙扫描过滤参数读取
    mk_ag_taskReadRssiFilterValueOperation,             //读取RSSI过滤规则
    mk_ag_taskReadFilterRelationshipOperation,          //读取广播内容过滤逻辑
    mk_ag_taskReadFilterTypeStatusOperation,            //读取过滤设备类型开关
    mk_ag_taskReadFilterByMacPreciseMatchOperation, //读取精准过滤MAC开关
    mk_ag_taskReadFilterByMacReverseFilterOperation,    //读取反向过滤MAC开关
    mk_ag_taskReadFilterMACAddressListOperation,        //读取MAC过滤列表
    mk_ag_taskReadFilterByAdvNamePreciseMatchOperation, //读取精准过滤ADV Name开关
    mk_ag_taskReadFilterByAdvNameReverseFilterOperation,    //读取反向过滤ADV Name开关
    mk_ag_taskReadFilterAdvNameListOperation,           //读取ADV Name过滤列表
    mk_ag_taskReadFilterByBeaconStatusOperation,        //读取iBeacon类型过滤开关
    mk_ag_taskReadFilterByBeaconMajorRangeOperation,    //读取iBeacon类型Major范围
    mk_ag_taskReadFilterByBeaconMinorRangeOperation,    //读取iBeacon类型Minor范围
    mk_ag_taskReadFilterByBeaconUUIDOperation,          //读取iBeacon类型UUID
    mk_ag_taskReadFilterByUIDStatusOperation,                //读取UID类型过滤开关
    mk_ag_taskReadFilterByUIDNamespaceIDOperation,           //读取UID类型过滤的Namespace ID
    mk_ag_taskReadFilterByUIDInstanceIDOperation,            //读取UID类型过滤的Instance ID
    mk_ag_taskReadFilterByURLStatusOperation,               //读取URL类型过滤开关
    mk_ag_taskReadFilterByURLContentOperation,              //读取URL过滤的内容
    mk_ag_taskReadFilterByTLMStatusOperation,               //读取TLM过滤开关
    mk_ag_taskReadFilterByTLMVersionOperation,              //读取TLM过滤类型
    mk_ag_taskReadFilterByBXPBeaconStatusOperation,      //读取BXP-iBeacon类型过滤开关
    mk_ag_taskReadFilterByBXPBeaconMajorRangeOperation,    //读取BXP-iBeacon类型Major范围
    mk_ag_taskReadFilterByBXPBeaconMinorRangeOperation,    //读取BXP-iBeacon类型Minor范围
    mk_ag_taskReadFilterByBXPBeaconUUIDOperation,          //读取BXP-iBeacon类型UUID
    mk_ag_taskReadBXPAccFilterStatusOperation,          //读取BeaconX Pro-ACC设备过滤开关
    mk_ag_taskReadBXPTHFilterStatusOperation,           //读取BeaconX Pro-T&H设备过滤开关
    mk_ag_taskReadBXPDeviceInfoFilterStatusOperation,       //读取BXP-DeviceInfo过滤条件开关
    mk_ag_taskReadBXPButtonFilterStatusOperation,           //读取BXP-Button过滤条件开关
    mk_ag_taskReadBXPButtonAlarmFilterStatusOperation,      //读取BXP-Button报警过滤开关
    mk_ag_taskReadFilterByBXPTagIDStatusOperation,         //读取BXP-T&S TagID类型开关
    mk_ag_taskReadPreciseMatchTagIDStatusOperation,        //读取BXP-T&S TagID类型精准过滤tagID开关
    mk_ag_taskReadReverseFilterTagIDStatusOperation,    //读取读取BXP-T&S TagID类型反向过滤tagID开关
    mk_ag_taskReadFilterBXPTagIDListOperation,             //读取BXP-T&S TagID过滤规则
    mk_ag_taskReadFilterBXPTofStatusOperation,              //读取BXP-TOF设备过滤开关
    mk_ag_taskReadFilterBXPTofMfgCodeListOperation,         //读取BXP-TOF设备过滤MFG code
    mk_ag_taskReadFilterByPirStatusOperation,           //读取PIR过滤开关
    mk_ag_taskReadFilterByPirDetectionStatusOperation,  //读取PIR设备过滤sensor_detection_status
    mk_ag_taskReadFilterByPirSensorSensitivityOperation,    //读取PIR设备过滤sensor_sensitivity
    mk_ag_taskReadFilterByPirDoorStatusOperation,           //读取PIR设备过滤door_status
    mk_ag_taskReadFilterByPirDelayResponseStatusOperation,  //读取PIR设备过滤delay_response_status
    mk_ag_taskReadFilterByPirMajorRangeOperation,           //读取PIR设备Major过滤范围
    mk_ag_taskReadFilterByPirMinorRangeOperation,           //读取PIR设备Minor过滤范围
    mk_ag_taskReadFilterByOtherStatusOperation,         //读取Other过滤条件开关
    mk_ag_taskReadFilterByOtherRelationshipOperation,   //读取Other过滤条件的逻辑关系
    mk_ag_taskReadFilterByOtherConditionsOperation,     //读取Other的过滤条件列表
    
#pragma mark - 定位参数读取
    mk_ag_taskReadOfflineFixStatusOperation,    //读取离线定位功能开关状态
    mk_ag_taskReadGpsLimitUploadStatusOperation,        //读取GPS极限上传开关
    mk_ag_taskReadOutdoorBLEReportIntervalOperation,    //读取室外蓝牙定位上报间隔
    mk_ag_taskReadOutdoorGPSReportIntervalOperation,    //读取室外GPS定位上报间隔
    mk_ag_taskReadBluetoothFixMechanismOperation,   //读取蓝牙定位机制
    mk_ag_taskReadBlePositioningTimeoutOperation,   //读取蓝牙定位超时时间
    mk_ag_taskReadBlePositioningNumberOfMacOperation,   //读取蓝牙定位成功MAC数量
    mk_ag_taskReadBeaconVoltageReportInBleFixOperation, //读取蓝牙beacon电压上报开关
    mk_ag_taskReadGPSFixPositioningTimeoutOperation,    //读取GPS定位超时时间
    mk_ag_taskReadGPSFixPDOPOperation,                  //读取GPS定位PDOP
    
    
#pragma mark - 设备控制参数配置
    mk_ag_taskPowerOffOperation,                        //关机
    mk_ag_taskRestartDeviceOperation,                   //配置设备重新入网
    mk_ag_taskFactoryResetOperation,                    //设备恢复出厂设置
    mk_ag_taskConfigDeviceTimeOperation,                //配置时间戳
    mk_ag_taskConfigTimeZoneOperation,                  //配置时区
    mk_ag_taskConfigHeartbeatIntervalOperation,         //配置设备心跳间隔
    mk_ag_taskConfigIndicatorSettingsOperation,         //配置指示灯开关状态
    mk_ag_taskConfigHallPowerOffStatusOperation,        //配置霍尔关机功能
    mk_ag_taskConfigShutdownPayloadStatusOperation,     //配置关机信息上报状态
    mk_ag_taskConfigThreeAxisWakeupConditionsOperation,         //配置三轴唤醒条件
    mk_ag_taskConfigThreeAxisMotionParametersOperation,         //配置运动检测判断
    
#pragma mark - 电池管理
    mk_ag_taskBatteryResetOperation,                    //清除电池电量数据
    mk_ag_taskConfigLowPowerPayloadStatusOperation,     //配置低电触发心跳开关状态
    mk_ag_taskConfigLowPowerPayloadIntervalOperation,   //配置低电状态下低电信息包上报间隔
    
    
#pragma mark - 蓝牙参数配置
    mk_ag_taskConfigNeedPasswordOperation,              //配置是否需要连接密码
    mk_ag_taskConfigPasswordOperation,                  //配置连接密码
    mk_ag_taskConfigBroadcastTimeoutOperation,          //配置蓝牙广播超时时间
    mk_ag_taskConfigBeaconStatusOperation,              //配置Beacon模式开关
    mk_ag_taskConfigAdvIntervalOperation,               //配置广播间隔
    mk_ag_taskConfigTxPowerOperation,                   //配置蓝牙TX Power
    mk_ag_taskConfigDeviceNameOperation,                //配置蓝牙广播名称
    
#pragma mark - 配置模式相关参数
    mk_ag_taskConfigWorkModeOperation,                  //配置工作模式
    mk_ag_taskConfigStandbyModePositioningStrategyOperation,        //配置待机模式定位策略
    mk_ag_taskConfigPeriodicModePositioningStrategyOperation,       //配置定期模式定位策略
    mk_ag_taskConfigPeriodicModeReportIntervalOperation,            //配置定期模式上报间隔
    mk_ag_taskConfigTimingModePositioningStrategyOperation,         //配置定时模式定位策略
    mk_ag_taskConfigTimingModeReportingTimePointOperation,          //配置定时模式时间点
    mk_ag_taskConfigMotionModeEventsNotifyEventOnStartOperation,    //配置运动模式-运动开始事件信息开关
    mk_ag_taskConfigMotionModeEventsFixOnStartOperation,            //配置运动模式-运动开始定位开关
    mk_ag_taskConfigMotionModePosStrategyOnStartOperation,          //配置运动开始定位策略
    mk_ag_taskConfigMotionModeNumberOfFixOnStartOperation,          //配置运动开始定位上报次数
    mk_ag_taskConfigMotionModeEventsNotifyEventInTripOperation,     //配置运动模式-运动中事件信息开关
    mk_ag_taskConfigMotionModeEventsFixInTripOperation,             //配置运动模式-运动中定位开关
    mk_ag_taskConfigMotionModePosStrategyInTripOperation,           //配置运动中定位策略
    mk_ag_taskConfigMotionModeReportIntervalInTripOperation,        //配置运动中定位间隔
    mk_ag_taskConfigMotionModeEventsNotifyEventOnEndOperation,      //配置运动模式-运动结束事件信息开关
    mk_ag_taskConfigMotionModeEventsFixOnEndOperation,              //配置运动模式-运动结束定位开关
    mk_ag_taskConfigMotionModePosStrategyOnEndOperation,            //配置运动结束定位策略
    mk_ag_taskConfigMotionModeReportIntervalOnEndOperation,         //配置运动结束定位间隔
    mk_ag_taskConfigMotionModeNumberOfFixOnEndOperation,            //配置运动结束定位次数
    mk_ag_taskConfigMotionModeTripEndTimeoutOperation,              //配置运动结束判断时间
    mk_ag_taskConfigMotionModeEventsFixOnStationaryStateOperation,  //配置运动模式-静止定位开关
    mk_ag_taskConfigPosStrategyOnStationaryOperation,               //配置运动静止状态定位策略
    mk_ag_taskConfigReportIntervalOnStationaryOperation,            //配置运动禁止状态上报间隔
    mk_ag_taskConfigTimeSegmentedModeStrategyOperation,             //配置定时+定期模式-定位策略
    mk_ag_taskConfigTimeSegmentedModeTimePeriodSettingOperation,    //配置定时+定期模式-定时时间段

#pragma mark - 蓝牙扫描过滤参数配置
    mk_ag_taskConfigRssiFilterValueOperation,           //配置rssi过滤规则
    mk_ag_taskConfigFilterRelationshipOperation,        //配置广播内容过滤逻辑
    mk_ag_taskConfigFilterByMacPreciseMatchOperation,   //配置精准过滤MAC开关
    mk_ag_taskConfigFilterByMacReverseFilterOperation,  //配置反向过滤MAC开关
    mk_ag_taskConfigFilterMACAddressListOperation,      //配置MAC过滤规则
    mk_ag_taskConfigFilterByAdvNamePreciseMatchOperation,   //配置精准过滤Adv Name开关
    mk_ag_taskConfigFilterByAdvNameReverseFilterOperation,  //配置反向过滤Adv Name开关
    mk_ag_taskConfigFilterAdvNameListOperation,             //配置Adv Name过滤规则
    mk_ag_taskConfigFilterByBeaconStatusOperation,          //配置iBeacon类型过滤开关
    mk_ag_taskConfigFilterByBeaconMajorOperation,           //配置iBeacon类型过滤的Major范围
    mk_ag_taskConfigFilterByBeaconMinorOperation,           //配置iBeacon类型过滤的Minor范围
    mk_ag_taskConfigFilterByBeaconUUIDOperation,            //配置iBeacon类型过滤的UUID
    mk_ag_taskConfigFilterByUIDStatusOperation,                 //配置UID类型过滤的开关状态
    mk_ag_taskConfigFilterByUIDNamespaceIDOperation,            //配置UID类型过滤的Namespace ID
    mk_ag_taskConfigFilterByUIDInstanceIDOperation,             //配置UID类型过滤的Instance ID
    mk_ag_taskConfigFilterByURLStatusOperation,                 //配置URL类型过滤的开关状态
    mk_ag_taskConfigFilterByURLContentOperation,                //配置URL类型过滤的内容
    mk_ag_taskConfigFilterByTLMStatusOperation,                 //配置TLM过滤开关
    mk_ag_taskConfigFilterByTLMVersionOperation,                //配置TLM过滤数据类型
    mk_ag_taskConfigFilterByBXPBeaconStatusOperation,          //配置BXP-iBeacon类型过滤开关
    mk_ag_taskConfigFilterByBXPBeaconMajorOperation,           //配置BXP-iBeacon类型过滤的Major范围
    mk_ag_taskConfigFilterByBXPBeaconMinorOperation,           //配置BXP-iBeacon类型过滤的Minor范围
    mk_ag_taskConfigFilterByBXPBeaconUUIDOperation,            //配置BXP-iBeacon类型过滤的UUID
    mk_ag_taskConfigBXPAccFilterStatusOperation,            //配置BeaconX Pro-ACC设备过滤开关
    mk_ag_taskConfigBXPTHFilterStatusOperation,             //配置BeaconX Pro-TH设备过滤开关
    mk_ag_taskConfigFilterByBXPDeviceInfoStatusOperation,       //配置BXP-DeviceInfo过滤开关
    mk_ag_taskConfigFilterByBXPButtonStatusOperation,           //配置BXP-Button过滤开关
    mk_ag_taskConfigFilterByBXPButtonAlarmStatusOperation,      //配置BXP-Button类型过滤内容
    mk_ag_taskConfigFilterByBXPTagIDStatusOperation,            //配置BXP-T&S TagID类型过滤开关
    mk_ag_taskConfigPreciseMatchTagIDStatusOperation,           //配置BXP-T&S TagID类型精准过滤Tag-ID开关
    mk_ag_taskConfigReverseFilterTagIDStatusOperation,          //配置BXP-T&S TagID类型反向过滤Tag-ID开关
    mk_ag_taskConfigFilterBXPTagIDListOperation,                //配置BXP-T&S TagID过滤规则
    mk_ag_taskConfigFilterByTofStatusOperation,                 //配置BXP-TOF设备过滤开关
    mk_ag_taskConfigFilterBXPTofListOperation,                  //配置BXP-TOF设备过滤开关
    mk_ag_taskConfigFilterByPirStatusOperation,             //配置PIR设备过滤开关
    mk_ag_taskConfigFilterByPirDetectionStatusOperation,    //配置PIR设备过滤sensor_detection_status
    mk_ag_taskConfigFilterByPirSensorSensitivityOperation,  //配置PIR设备过滤sensor_sensitivity
    mk_ag_taskConfigFilterByPirDoorStatusOperation,         //配置PIR设备过滤door_status
    mk_ag_taskConfigFilterByPirDelayResponseStatusOperation,    //配置PIR设备过滤delay_response_status
    mk_ag_taskConfigFilterByPirMajorOperation,                  //配置PIR设备Major过滤范围
    mk_ag_taskConfigFilterByPirMinorOperation,                  //配置PIR设备Minor过滤范围
    mk_ag_taskConfigFilterByOtherStatusOperation,           //配置Other过滤关系开关
    mk_ag_taskConfigFilterByOtherRelationshipOperation,     //配置Other过滤条件逻辑关系
    mk_ag_taskConfigFilterByOtherConditionsOperation,       //配置Other过滤条件列表
    
#pragma mark - 密码特征
    mk_ag_connectPasswordOperation,             //连接设备时候发送密码
    
#pragma mark - 设备LoRa参数读取
    mk_ag_taskReadLorawanNetworkStatusOperation,    //读取LoRaWAN网络状态
    mk_ag_taskReadLorawanRegionOperation,           //读取LoRaWAN频段
    mk_ag_taskReadLorawanModemOperation,            //读取LoRaWAN入网类型
    mk_ag_taskReadLorawanDEVEUIOperation,           //读取LoRaWAN DEVEUI
    mk_ag_taskReadLorawanAPPEUIOperation,           //读取LoRaWAN APPEUI
    mk_ag_taskReadLorawanAPPKEYOperation,           //读取LoRaWAN APPKEY
    mk_ag_taskReadLorawanDEVADDROperation,          //读取LoRaWAN DEVADDR
    mk_ag_taskReadLorawanAPPSKEYOperation,          //读取LoRaWAN APPSKEY
    mk_ag_taskReadLorawanNWKSKEYOperation,          //读取LoRaWAN NWKSKEY
    mk_ag_taskReadLorawanADRACKLimitOperation,              //读取ADR_ACK_LIMIT
    mk_ag_taskReadLorawanADRACKDelayOperation,              //读取ADR_ACK_DELAY
    mk_ag_taskReadLorawanCHOperation,               //读取LoRaWAN CH
    mk_ag_taskReadLorawanDROperation,               //读取LoRaWAN DR
    mk_ag_taskReadLorawanUplinkStrategyOperation,   //读取LoRaWAN数据发送策略
    mk_ag_taskReadLorawanDutyCycleStatusOperation,  //读取dutycyle
    mk_ag_taskReadLorawanDevTimeSyncIntervalOperation,  //读取同步时间同步间隔
    mk_ag_taskReadLorawanNetworkCheckIntervalOperation, //读取网络确认间隔
    mk_ag_taskReadHeartbeatPayloadDataOperation,            //读取心跳包上行配置
    mk_ag_taskReadLowPowerPayloadDataOperation,             //读取低电信息包上行配置
    mk_ag_taskReadEventPayloadDataOperation,                //读取事件信息包上行配置
    mk_ag_taskReadPositioningPayloadDataOperation,          //读取定位包上行配置
    mk_ag_taskReadShockPayloadDataOperation,                //读取震动检测包上行配置
    mk_ag_taskReadManDownDetectionPayloadDataOperation,     //读取闲置检测包上行配置
    mk_ag_taskReadGPSLimitPayloadDataOperation,             //读取GPS极限定位包上行配置
    
#pragma mark - 辅助功能读取
    mk_ag_taskReadDownlinkPositioningStrategyOperation,     //读取下行请求定位策略
    mk_ag_taskReadShockDetectionStatusOperation,            //读取震动检测状态
    mk_ag_taskReadShockThresholdsOperation,                 //读取震动检测阈值
    mk_ag_taskReadShockDetectionReportIntervalOperation,    //读取震动上法间隔
    mk_ag_taskReadShockTimeoutOperation,                    //读取震动次数判断间隔
    mk_ag_taskReadManDownDetectionOperation,                //读取闲置功能使能
    mk_ag_taskReadIdleDetectionTimeoutOperation,            //读取闲置超时时间
    mk_ag_taskReadTiltDetectionStatusOperation,         //读取倾斜检测开关
    mk_ag_taskReadIdleDetectionSampleRateOperation,         //读取倾斜检测功能下三轴采样率
    mk_ag_taskReadTiltDelayTimeOperation,               //读取倾斜检测Delay时间
    mk_ag_taskReadTiltDetectionJudgeTimeoutOperation,   //读取倾斜检测超时时间
    mk_ag_taskReadTiltDetectionReportIntervalOperation, //读取倾斜检测数据包上报间隔
    mk_ag_taskReadInitialXAxisOperation,                //读取X轴初始面角度
    mk_ag_taskReadInitialYAxisOperation,                //读取Y轴初始面角度
    mk_ag_taskReadInitialZAxisOperation,                //读取Z轴初始面角度
    mk_ag_taskReadTiltAngleThresholdXOperation,         //读取X轴偏移角度阈值
    mk_ag_taskReadTiltAngleThresholdYOperation,         //读取Y轴偏移角度阈值
    mk_ag_taskReadTiltAngleThresholdZOperation,         //读取Z轴偏移角度阈值
    mk_ag_taskReadTiltAngleJudgeRelationshipOperation,  //读取倾斜检测阈值判定条件
    mk_ag_taskReadTiltWakeupConditionsOperation,        //读取倾斜唤醒条件
    
#pragma mark - 设备LoRa参数配置
    mk_ag_taskConfigRegionOperation,                    //配置LoRaWAN的region
    mk_ag_taskConfigModemOperation,                     //配置LoRaWAN的入网类型
    mk_ag_taskConfigDEVEUIOperation,                    //配置LoRaWAN的devEUI
    mk_ag_taskConfigAPPEUIOperation,                    //配置LoRaWAN的appEUI
    mk_ag_taskConfigAPPKEYOperation,                    //配置LoRaWAN的appKey
    mk_ag_taskConfigDEVADDROperation,                   //配置LoRaWAN的DevAddr
    mk_ag_taskConfigAPPSKEYOperation,                   //配置LoRaWAN的APPSKEY
    mk_ag_taskConfigNWKSKEYOperation,                   //配置LoRaWAN的NwkSKey
    mk_ag_taskConfigLorawanADRACKLimitOperation,        //配置ADR_ACK_LIMIT
    mk_ag_taskConfigLorawanADRACKDelayOperation,        //配置ADR_ACK_DELAY
    mk_ag_taskConfigCHValueOperation,                   //配置LoRaWAN的CH值
    mk_ag_taskConfigDRValueOperation,                   //配置LoRaWAN的DR值
    mk_ag_taskConfigUplinkStrategyOperation,            //配置LoRaWAN数据发送策略
    mk_ag_taskConfigDutyCycleStatusOperation,           //配置LoRaWAN的duty cycle
    mk_ag_taskConfigTimeSyncIntervalOperation,          //配置LoRaWAN的同步指令间隔
    mk_ag_taskConfigNetworkCheckIntervalOperation,      //配置LoRaWAN的LinkCheckReq间隔
    mk_ag_taskConfigHeartbeatPayloadOperation,          //配置心跳包上行配置
    mk_ag_taskConfigLowPowerPayloadOperation,           //配置低电信息包上行配置
    mk_ag_taskConfigEventPayloadWithMessageTypeOperation,   //配置事件信息包上行配置
    mk_ag_taskConfigPositioningPayloadOperation,        //配置定位包上行配置
    mk_ag_taskConfigShockPayloadOperation,              //配置震动检测包上行配置
    mk_ag_taskConfigManDownDetectionPayloadOperation,   //配置闲置检测包上行配置
    mk_ag_taskConfigGPSLimitPayloadOperation,           //配置GPS极限定位包上行配置
    
    
#pragma mark - 辅助功能配置
    mk_ag_taskConfigDownlinkPositioningStrategyyOperation,  //配置下行请求定位策略
    mk_ag_taskConfigShockDetectionStatusOperation,          //配置震动检测使能
    mk_ag_taskConfigShockThresholdsOperation,               //配置震动检测阈值
    mk_ag_taskConfigShockDetectionReportIntervalOperation,  //配置震动上发间隔
    mk_ag_taskConfigShockTimeoutOperation,                  //配置震动次数判断间隔
    mk_ag_taskConfigManDownDetectionStatusOperation,            //配置闲置功能使能
    mk_ag_taskConfigIdleDetectionTimeoutOperation,              //配置闲置超时时间
    mk_ag_taskConfigIdleStutasResetOperation,                   //闲置状态清除
    mk_ag_taskConfigTiltDetectionStatusOperation,           //配置倾斜检测开关
    mk_ag_taskConfigIdleDetectionSampleRateOperation,       //配置倾斜检测功能下三轴采样率
    mk_ag_taskConfigTiltDelayTimeOperation,                 //配置倾斜检测Delay时间
    mk_ag_taskConfigTiltDetectionJudgeTimeoutOperation,     //配置倾斜检测超时时间
    mk_ag_taskConfigTiltDetectionReportIntervalOperation,   //配置倾斜检测数据包上报间隔
    mk_ag_taskConfigInitialXAxisOperation,                  //配置X轴初始面角度
    mk_ag_taskConfigInitialYAxisOperation,                  //配置Y轴初始面角度
    mk_ag_taskConfigInitialZAxisOperation,                  //配置Z轴初始面角度
    mk_ag_taskConfigTiltAngleThresholdXOperation,           //配置X轴偏移角度阈值
    mk_ag_taskConfigTiltAngleThresholdYOperation,           //配置Y轴偏移角度阈值
    mk_ag_taskConfigTiltAngleThresholdZOperation,           //配置Z轴偏移角度阈值
    mk_ag_taskConfigTiltAngleJudgeRelationshipOperation,    //配置倾斜检测阈值判定条件
    mk_ag_taskConfigTiltWakeupConditionsOperation,          //配置倾斜唤醒条件
    
#pragma mark - 定位参数配置
    mk_ag_taskConfigOfflineFixOperation,                //配置离线定位功能开关状态
    mk_ag_taskConfigGpsLimitUploadStatusOperation,      //配置GPS极限上传开关
    mk_ag_taskConfigOutdoorBLEReportIntervalOperation,      //配置室外蓝牙定位上报间隔
    mk_ag_taskConfigOutdoorGPSReportIntervalOperation,      //配置室外GPS定位上报间隔
    mk_ag_taskConfigBluetoothFixMechanismOperation,     //配置蓝牙定位机制
    mk_ag_taskConfigBlePositioningTimeoutOperation,     //配置蓝牙定位超时时间
    mk_ag_taskConfigBlePositioningNumberOfMacOperation,     //配置蓝牙定位mac数量
    mk_ag_taskConfigBeaconVoltageReportInBleFixStatusOperation, //配置蓝牙beacon电压上报开关
    mk_ag_taskConfigGPSFixPositioningTimeoutOperation,      //配置GPS定位超时时间
    mk_ag_taskConfigGPSFixPDOPOperation,                    //配置GPS定位PDOP
    
    
#pragma mark - 存储数据协议
    mk_ag_taskReadNumberOfDaysStoredDataOperation,      //读取多少天本地存储的数据
    mk_ag_taskClearAllDatasOperation,                   //清除存储的所有数据
    mk_ag_taskPauseSendLocalDataOperation,              //暂停/恢复数据传输
};
