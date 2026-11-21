#import "MKAGDownlinkModel.h"

#import "MKAGInterface.h"
#import "MKAGInterface+MKAGConfig.h"

@implementation MKAGDownlinkModel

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
