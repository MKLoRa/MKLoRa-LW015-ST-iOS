//
//  MKFilterByRawDataProtocol.h
//  MKFilterPagesModule
//
//  Created by aa on 2025/6/10.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Section 2 支持的 Raw Data 类型
typedef NS_ENUM(NSInteger, mk_filterByRawDataType) {
    mk_filterByRawDataType_BXPButton,
    mk_filterByRawDataType_BXPTS,
    mk_filterByRawDataType_PIR,
    mk_filterByRawDataType_TOF,
    mk_filterByRawDataType_Other,
};

@protocol MKFilterByRawDataProtocol <NSObject>

@required

/// 页面标题
@property (nonatomic, copy) NSString *pageTitle;

#pragma mark - Section 0 status

@property (nonatomic, assign) BOOL iBeacon;
@property (nonatomic, assign) BOOL uid;
@property (nonatomic, assign) BOOL url;
@property (nonatomic, assign) BOOL tlm;
@property (nonatomic, assign) BOOL bxpBeacon;

#pragma mark - Section 1 status (BXP switches)

@property (nonatomic, assign) BOOL bxpDeviceInfo;
@property (nonatomic, assign) BOOL bxpAcc;
@property (nonatomic, assign) BOOL bxpTH;

#pragma mark - Section 2 status

@property (nonatomic, assign) BOOL bxpButton;
@property (nonatomic, assign) BOOL bxpTag;
@property (nonatomic, assign) BOOL pir;
@property (nonatomic, assign) BOOL tof;
@property (nonatomic, assign) BOOL other;

#pragma mark - Section 2 configuration

/// 返回 section2 支持的类型列表
- (NSArray<NSNumber *> *)supportedRawDataTypesForSection2;

#pragma mark - Push Handlers

/// push 到对应的 filter 子页面
/// @param type 原始类型（section 0: 0-4 对应 iBeacon/UID/URL/TLM/BXP-iBeacon; section 2: mk_filterByRawDataType 枚举值）
/// @param nav 当前导航控制器
- (void)pushFilterControllerForType:(NSInteger)type navController:(UINavigationController *)nav;

#pragma mark - BXP Switch Config

/// 配置 BXP Device Info 开关
- (void)configBXPDeviceInfoStatus:(BOOL)isOn
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置 BXP ACC 开关
- (void)configBXPAccStatus:(BOOL)isOn
                   sucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;

/// 配置 BXP T&H 开关
- (void)configBXPTHStatus:(BOOL)isOn
                  sucBlock:(void (^)(void))sucBlock
               failedBlock:(void (^)(NSError *error))failedBlock;

#pragma mark - Data Read

- (void)readDataWithSucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
