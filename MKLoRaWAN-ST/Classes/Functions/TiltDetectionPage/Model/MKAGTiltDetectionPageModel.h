//
//  MKAGTiltDetectionPageModel.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2026/8/6.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAGTiltDetectionPageModel : NSObject

/// Tilt Detection
@property (nonatomic, assign)BOOL isOn;

/*
 Idle Detection Sample Rate
 0:1hz
 1:10hz
 2:25hz
 3:50hz
 4:100hz
 5:200hz
 6:400hz
 */
@property (nonatomic, assign)NSInteger sampleRate;

/// Tilt Delay time
@property (nonatomic, copy)NSString *delayTime;

/// Tilt Detection Judge Timeout
@property (nonatomic, copy)NSString *timeout;

/// Tilt Detection Report Interval
@property (nonatomic, copy)NSString *reportInterval;

/// Initial Surface Configuration
/// X-axis
@property (nonatomic, copy)NSString *iXaxis;

/// Y-axis
@property (nonatomic, copy)NSString *iYaxis;

/// Z-axis
@property (nonatomic, copy)NSString *iZaxis;

/// Tilt Angle Configuration
/// X-axis Tilt Angle Thresholds
@property (nonatomic, copy)NSString *xAngleThreshold;

/// Y-axis Tilt Angle Thresholds
@property (nonatomic, copy)NSString *yAngleThreshold;

/// Z-axis Tilt Angle Thresholds
@property (nonatomic, copy)NSString *zAngleThreshold;

/*
 Tilt Angle Judge Relationship
 0:X
 1:Y
 2:Z
 3:X&Y
 4:X&Z
 5:Y&Z
 6:X&Y&Z
 7:X|Y
 8:X|Z
 9:Y|Z
 10:X|Y|Z
 */
@property (nonatomic, assign)NSInteger relationShip;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
