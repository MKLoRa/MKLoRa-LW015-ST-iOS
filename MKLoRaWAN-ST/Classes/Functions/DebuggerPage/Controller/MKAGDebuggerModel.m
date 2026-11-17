//
//  MKAGDebuggerModel.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2023/7/5.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKAGDebuggerModel.h"

#import "MKAGCentralManager.h"
#import "MKAGLogDatabaseManager.h"

@interface MKAGDebuggerModel ()<mk_ag_centralManagerLogDelegate>

@property (nonatomic, copy)void (^logBlock)(NSString *log);

@end

@implementation MKAGDebuggerModel

#pragma mark - MKLoRaDebuggerPageProtocol
- (void)fetchLogDataWithSucBlock:(void (^)(NSArray<NSDictionary *> * _Nonnull))sucBlock
                     failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKAGLogDatabaseManager readLocalLogsWithMacAddress:self.macAddress
                                               sucBlock:sucBlock
                                            failedBlock:failedBlock];
}

- (void)deleteAllLogsWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKAGLogDatabaseManager deleteDatasWithMacAddress:self.macAddress
                                             sucBlock:sucBlock
                                          failedBlock:failedBlock];
}

- (void)insertLogDatas:(NSArray<NSDictionary *> *)logList
            macAddress:(NSString *)macAddress
             sucBlock:(void (^)(void))sucBlock
          failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKAGLogDatabaseManager insertLogDatas:logList
                                macAddress:macAddress
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
}

- (void)startDebuggerModeWithLogBlock:(void (^)(NSString * _Nonnull))logBlock {
    self.logBlock = logBlock;
    [MKAGCentralManager shared].logDelegate = self;
    [[MKAGCentralManager shared] notifyLogData:YES];
}

- (void)stopDebuggerMode {
    self.logBlock = nil;
    [[MKAGCentralManager shared] notifyLogData:NO];
}

#pragma mark - mk_ag_centralManagerLogDelegate
- (void)mk_ag_receiveLog:(NSString *)deviceLog {
    if (!self.logBlock || deviceLog.length == 0) {
        return;
    }
    self.logBlock(deviceLog);
}

#pragma mark - getter
- (BOOL)isDeviceConnected {
    return ([MKAGCentralManager shared].connectStatus == mk_ag_centralConnectStatusConnected);
}

@end
