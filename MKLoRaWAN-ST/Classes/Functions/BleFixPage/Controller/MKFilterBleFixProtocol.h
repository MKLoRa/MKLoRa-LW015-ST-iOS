//
//  MKFilterBleFixProtocol.h
//  MKFilterPagesModule
//
//  Created by aa on 2025/6/10.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol MKFilterBleFixProtocol <NSObject>

@required

/// 页面标题
@property (nonatomic, copy) NSString *pageTitle;

/// 保存按钮图标
@property (nonatomic, strong) UIImage *saveIcon;

/// 1~10
@property (nonatomic, copy) NSString *timeout;

/// 1~15
@property (nonatomic, copy) NSString *number;

/// @"0":Time Priority, @"1":Rssi Priority.
@property (nonatomic, assign) NSInteger priority;

/// -127~0
@property (nonatomic, assign) NSInteger rssi;

/// Filter Relationship index
@property (nonatomic, assign) NSInteger relationship;

/// Bluetooth Fix Mechanism data list
- (NSArray<NSString *> *)priorityDataList;

/// Filter Relationship data list
- (NSArray<NSString *> *)relationshipDataList;

#pragma mark - Value Changed Callbacks

/// timeout textField 值变更
- (void)timeoutTextFieldValueChanged:(NSString *)value;

/// number textField 值变更
- (void)numberOfMACTextFieldValueChanged:(NSString *)value;

/// RSSI slider 值变更
- (void)rssiSliderValueChanged:(NSInteger)value;

/// Bluetooth Fix Mechanism 变更
- (void)priorityRelationshipChanged:(NSInteger)index;

/// Filter Relationship 变更
- (void)filterRelationshipChanged:(NSInteger)index;

#pragma mark - Push Handlers

/// push Filter by MAC 页面
- (void)pushFilterByMACControllerWithNav:(UINavigationController *)nav;

/// push Filter by ADV Name 页面
- (void)pushFilterByAdvNameControllerWithNav:(UINavigationController *)nav;

/// push Filter by Raw Data 页面
- (void)pushFilterByRawDataControllerWithNav:(UINavigationController *)nav;

#pragma mark - Data Read/Config

- (void)readDataWithSucBlock:(void (^)(void))sucBlock
                failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
