//
//  MKAGDownlinkController.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAGDownlinkController.h"

#import "MKAGInterface.h"
#import "MKAGInterface+MKAGConfig.h"

@interface MKAGDownlinkPageAdapter : NSObject <MKLoRaDownlinkPageProtocol>

@property (nonatomic, assign) NSInteger positioningStrategy;

@end

@implementation MKAGDownlinkPageAdapter

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKAGInterface ag_readDownlinkPositioningStrategyWithSucBlock:^(id  _Nonnull returnData) {
        self.positioningStrategy = [returnData[@"result"][@"strategy"] integerValue];
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKAGInterface ag_configDownlinkPositioningStrategy:self.positioningStrategy sucBlock:^{
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

@end

@implementation MKAGDownlinkController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAGDownlinkPageAdapter alloc] init];
    }
    return self;
}

@end
