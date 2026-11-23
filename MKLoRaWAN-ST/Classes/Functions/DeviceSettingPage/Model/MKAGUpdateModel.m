#import "MKAGUpdateModel.h"

#import "MKAGCentralManager.h"

@implementation MKAGUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return YES;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKAGCentralManager shared].peripheral;
}

- (void)mk_lora_update_disconnect {
    [[MKAGCentralManager shared] disconnect];
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_ag_startDfuProcessNotification";
}

- (NSString *)mk_lora_update_dfuStateChangedNotificationName {
    return @"mk_ag_dfuStateChangedNotification";
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKAGCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_ag_centralDeallocNotification" object:nil];
}

@end
