//
//  MKAGScanPageCell.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@protocol MKAGScanPageCellDelegate <NSObject>

/// 连接按钮点击事件
/// @param index 当前cell的row
- (void)ag_scanCellConnectButtonPressed:(NSInteger)index;

@end

@class MKAGScanPageModel;
@interface MKAGScanPageCell : MKBaseCell

@property (nonatomic, strong)MKAGScanPageModel *dataModel;

@property (nonatomic, weak)id <MKAGScanPageCellDelegate>delegate;

+ (MKAGScanPageCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
