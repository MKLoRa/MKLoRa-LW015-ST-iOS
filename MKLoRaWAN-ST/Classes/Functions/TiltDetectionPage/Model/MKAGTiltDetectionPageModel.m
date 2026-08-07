//
//  MKAGTiltDetectionPageModel.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2026/8/6.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKAGTiltDetectionPageModel.h"

#import "MKMacroDefines.h"

#import "MKAGInterface.h"
#import "MKAGInterface+MKAGConfig.h"

@interface MKAGTiltDetectionPageModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKAGTiltDetectionPageModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readTiltDetectionStatus]) {
            [self operationFailedBlockWithMsg:@"Read Tilt Detection Status Error" block:failedBlock];
            return;
        }
        if (![self readIdleDetectionSampleRate]) {
            [self operationFailedBlockWithMsg:@"Read Idle Detection Sample Rate Error" block:failedBlock];
            return;
        }
        if (![self readTiltDelayTime]) {
            [self operationFailedBlockWithMsg:@"Read Tilt Delay Time Error" block:failedBlock];
            return;
        }
        if (![self readTiltDetectionJudgeTimeout]) {
            [self operationFailedBlockWithMsg:@"Read Tilt Detection Judge Timeout Error" block:failedBlock];
            return;
        }
        if (![self readTiltDetectionReportInterval]) {
            [self operationFailedBlockWithMsg:@"Read Tilt Detection Report Interval Error" block:failedBlock];
            return;
        }
        if (![self readInitialXAxis]) {
            [self operationFailedBlockWithMsg:@"Read Initial X-Axis Error" block:failedBlock];
            return;
        }
        if (![self readInitialYAxis]) {
            [self operationFailedBlockWithMsg:@"Read Initial Y-Axis Error" block:failedBlock];
            return;
        }
        if (![self readInitialZAxis]) {
            [self operationFailedBlockWithMsg:@"Read Initial Z-Axis Error" block:failedBlock];
            return;
        }
        if (![self readTiltAngleThresholdX]) {
            [self operationFailedBlockWithMsg:@"Read Tilt Angle Threshold X Error" block:failedBlock];
            return;
        }
        if (![self readTiltAngleThresholdY]) {
            [self operationFailedBlockWithMsg:@"Read Tilt Angle Threshold Y Error" block:failedBlock];
            return;
        }
        if (![self readTiltAngleThresholdZ]) {
            [self operationFailedBlockWithMsg:@"Read Tilt Angle Threshold Z Error" block:failedBlock];
            return;
        }
        if (![self readTiltAngleJudgeRelationship]) {
            [self operationFailedBlockWithMsg:@"Read Tilt Angle Judge Relationship Error" block:failedBlock];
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
        if (![self configTiltDetectionStatus]) {
            [self operationFailedBlockWithMsg:@"Config Tilt Detection Status Error" block:failedBlock];
            return;
        }
        if (![self configIdleDetectionSampleRate]) {
            [self operationFailedBlockWithMsg:@"Config Idle Detection Sample Rate Error" block:failedBlock];
            return;
        }
        if (![self configTiltDelayTime]) {
            [self operationFailedBlockWithMsg:@"Config Tilt Delay Time Error" block:failedBlock];
            return;
        }
        if (![self configTiltDetectionJudgeTimeout]) {
            [self operationFailedBlockWithMsg:@"Config Tilt Detection Judge Timeout Error" block:failedBlock];
            return;
        }
        if (![self configTiltDetectionReportInterval]) {
            [self operationFailedBlockWithMsg:@"Config Tilt Detection Report Interval Error" block:failedBlock];
            return;
        }
        if (![self configInitialXAxis]) {
            [self operationFailedBlockWithMsg:@"Config Initial X-Axis Error" block:failedBlock];
            return;
        }
        if (![self configInitialYAxis]) {
            [self operationFailedBlockWithMsg:@"Config Initial Y-Axis Error" block:failedBlock];
            return;
        }
        if (![self configInitialZAxis]) {
            [self operationFailedBlockWithMsg:@"Config Initial Z-Axis Error" block:failedBlock];
            return;
        }
        if (![self configTiltAngleThresholdX]) {
            [self operationFailedBlockWithMsg:@"Config Tilt Angle Threshold X Error" block:failedBlock];
            return;
        }
        if (![self configTiltAngleThresholdY]) {
            [self operationFailedBlockWithMsg:@"Config Tilt Angle Threshold Y Error" block:failedBlock];
            return;
        }
        if (![self configTiltAngleThresholdZ]) {
            [self operationFailedBlockWithMsg:@"Config Tilt Angle Threshold Z Error" block:failedBlock];
            return;
        }
        if (![self configTiltAngleJudgeRelationship]) {
            [self operationFailedBlockWithMsg:@"Config Tilt Angle Judge Relationship Error" block:failedBlock];
            return;
        }
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - Read Interface
- (BOOL)readTiltDetectionStatus {
    __block BOOL success = NO;
    [MKAGInterface ag_readTiltDetectionStatusWithSucBlock:^(id returnData) {
        success = YES;
        self.isOn = [returnData[@"result"][@"isOn"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readIdleDetectionSampleRate {
    __block BOOL success = NO;
    [MKAGInterface ag_readIdleDetectionSampleRateWithSucBlock:^(id returnData) {
        success = YES;
        self.sampleRate = [returnData[@"result"][@"sampleRate"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTiltDelayTime {
    __block BOOL success = NO;
    [MKAGInterface ag_readTiltDelayTimeWithSucBlock:^(id returnData) {
        success = YES;
        self.delayTime = returnData[@"result"][@"delayTime"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTiltDetectionJudgeTimeout {
    __block BOOL success = NO;
    [MKAGInterface ag_readTiltDetectionJudgeTimeoutWithSucBlock:^(id returnData) {
        success = YES;
        self.timeout = returnData[@"result"][@"timeout"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTiltDetectionReportInterval {
    __block BOOL success = NO;
    [MKAGInterface ag_readTiltDetectionReportIntervalWithSucBlock:^(id returnData) {
        success = YES;
        self.reportInterval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readInitialXAxis {
    __block BOOL success = NO;
    [MKAGInterface ag_readInitialXAxisWithSucBlock:^(id returnData) {
        success = YES;
        self.iXaxis = returnData[@"result"][@"axis"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readInitialYAxis {
    __block BOOL success = NO;
    [MKAGInterface ag_readInitialYAxisWithSucBlock:^(id returnData) {
        success = YES;
        self.iYaxis = returnData[@"result"][@"axis"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readInitialZAxis {
    __block BOOL success = NO;
    [MKAGInterface ag_readInitialZAxisWithSucBlock:^(id returnData) {
        success = YES;
        self.iZaxis = returnData[@"result"][@"axis"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTiltAngleThresholdX {
    __block BOOL success = NO;
    [MKAGInterface ag_readTiltAngleThresholdXWithSucBlock:^(id returnData) {
        success = YES;
        self.xAngleThreshold = returnData[@"result"][@"threshold"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTiltAngleThresholdY {
    __block BOOL success = NO;
    [MKAGInterface ag_readTiltAngleThresholdYWithSucBlock:^(id returnData) {
        success = YES;
        self.yAngleThreshold = returnData[@"result"][@"threshold"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTiltAngleThresholdZ {
    __block BOOL success = NO;
    [MKAGInterface ag_readTiltAngleThresholdZWithSucBlock:^(id returnData) {
        success = YES;
        self.zAngleThreshold = returnData[@"result"][@"threshold"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readTiltAngleJudgeRelationship {
    __block BOOL success = NO;
    [MKAGInterface ag_readTiltAngleJudgeRelationshipWithSucBlock:^(id returnData) {
        success = YES;
        self.relationShip = [returnData[@"result"][@"relationship"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - Config Interface
- (BOOL)configTiltDetectionStatus {
    __block BOOL success = NO;
    [MKAGInterface ag_configTiltDetectionStatus:self.isOn sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configIdleDetectionSampleRate {
    __block BOOL success = NO;
    [MKAGInterface ag_configIdleDetectionSampleRate:(mk_ag_idleDetectionSampleRate)self.sampleRate sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTiltDelayTime {
    __block BOOL success = NO;
    [MKAGInterface ag_configTiltDelayTime:[self.delayTime integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTiltDetectionJudgeTimeout {
    __block BOOL success = NO;
    [MKAGInterface ag_configTiltDetectionJudgeTimeout:[self.timeout integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTiltDetectionReportInterval {
    __block BOOL success = NO;
    [MKAGInterface ag_configTiltDetectionReportInterval:[self.reportInterval integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configInitialXAxis {
    __block BOOL success = NO;
    [MKAGInterface ag_configInitialXAxis:[self.iXaxis integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configInitialYAxis {
    __block BOOL success = NO;
    [MKAGInterface ag_configInitialYAxis:[self.iYaxis integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configInitialZAxis {
    __block BOOL success = NO;
    [MKAGInterface ag_configInitialZAxis:[self.iZaxis integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTiltAngleThresholdX {
    __block BOOL success = NO;
    [MKAGInterface ag_configTiltAngleThresholdX:[self.xAngleThreshold integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTiltAngleThresholdY {
    __block BOOL success = NO;
    [MKAGInterface ag_configTiltAngleThresholdY:[self.yAngleThreshold integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTiltAngleThresholdZ {
    __block BOOL success = NO;
    [MKAGInterface ag_configTiltAngleThresholdZ:[self.zAngleThreshold integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configTiltAngleJudgeRelationship {
    __block BOOL success = NO;
    [MKAGInterface ag_configTiltAngleJudgeRelationship:(mk_ag_tiltAngleJudgeRelationship)self.relationShip sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError *error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - Private Method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"TiltDetectionParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    });
}

- (BOOL)validParams {
    // isOn 不需要验证，BOOL类型总是有效
    
    // sampleRate 范围 0~6
    if (self.sampleRate < 0 || self.sampleRate > 6) {
        return NO;
    }
    
    // delayTime 0~86400
    if (!ValidStr(self.delayTime) || [self.delayTime integerValue] < 0 || [self.delayTime integerValue] > 86400) {
        return NO;
    }
    
    // timeout 1~255
    if (!ValidStr(self.timeout) || [self.timeout integerValue] < 1 || [self.timeout integerValue] > 255) {
        return NO;
    }
    
    // reportInterval 3~65535
    if (!ValidStr(self.reportInterval) || [self.reportInterval integerValue] < 3 || [self.reportInterval integerValue] > 65535) {
        return NO;
    }
    
    // iXaxis, iYaxis, iZaxis -90~90
    if (!ValidStr(self.iXaxis) || [self.iXaxis integerValue] < -90 || [self.iXaxis integerValue] > 90) {
        return NO;
    }
    if (!ValidStr(self.iYaxis) || [self.iYaxis integerValue] < -90 || [self.iYaxis integerValue] > 90) {
        return NO;
    }
    if (!ValidStr(self.iZaxis) || [self.iZaxis integerValue] < -90 || [self.iZaxis integerValue] > 90) {
        return NO;
    }
    
    // xAngleThreshold, yAngleThreshold, zAngleThreshold 0~90
    if (!ValidStr(self.xAngleThreshold) || [self.xAngleThreshold integerValue] < 0 || [self.xAngleThreshold integerValue] > 90) {
        return NO;
    }
    if (!ValidStr(self.yAngleThreshold) || [self.yAngleThreshold integerValue] < 0 || [self.yAngleThreshold integerValue] > 90) {
        return NO;
    }
    if (!ValidStr(self.zAngleThreshold) || [self.zAngleThreshold integerValue] < 0 || [self.zAngleThreshold integerValue] > 90) {
        return NO;
    }
    
    // relationShip 0~10
    if (self.relationShip < 0 || self.relationShip > 10) {
        return NO;
    }
    
    return YES;
}

#pragma mark - Getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("TiltDetectionQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
