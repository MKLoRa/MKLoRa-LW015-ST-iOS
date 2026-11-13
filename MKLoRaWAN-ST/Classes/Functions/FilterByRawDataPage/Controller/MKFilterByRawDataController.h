//
//  MKFilterByRawDataController.h
//  MKFilterPagesModule
//
//  Created by aa on 2025/6/10.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import "MKBaseViewController.h"

#import "MKFilterByRawDataProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKFilterByRawDataController : MKBaseViewController

@property (nonatomic, strong) id<MKFilterByRawDataProtocol> protocol;

/// 用 protocol 对象初始化
- (instancetype)initWithProtocol:(id<MKFilterByRawDataProtocol>)protocol;

@end

NS_ASSUME_NONNULL_END
