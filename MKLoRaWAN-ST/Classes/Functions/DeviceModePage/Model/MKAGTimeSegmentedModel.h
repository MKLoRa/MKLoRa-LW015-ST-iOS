//
//  MKAGTimeSegmentedModel.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/11/21.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAGSDKNormalDefines.h"

#import "MKLoRaTimeSegmentedPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAGTimeSegmentedTimePeriodModel : MKLoRaTimeSegmentedTimePeriodModel<mk_ag_timeSegmentedModeTimePeriodSettingProtocol>

@end

@interface MKAGTimeSegmentedModel : NSObject<MKLoRaTimeSegmentedPageProtocol>

/*
 0:BLE
 1:GPS
 2:BLE+GPS
 3:BLE*GPS
 4:BLE&GPS
 */
@property (nonatomic, assign)NSInteger strategy;

@property (nonatomic, strong)NSArray <MKLoRaTimeSegmentedTimePeriodModel *>*pointList;

@property (nonatomic, assign)NSInteger maxPointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKLoRaTimeSegmentedTimePeriodModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;



@end

NS_ASSUME_NONNULL_END
