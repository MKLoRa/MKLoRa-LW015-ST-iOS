//
//  MKAGTextButtonCell.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/5/26.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAGTextButtonCellModel : NSObject

/// cell唯一识别号
@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *leftMsg;

@property (nonatomic, copy)NSString *rightMsg;

@property (nonatomic, copy)NSString *rightButtonTitle;

@end

@protocol MKAGTextButtonCellDelegate <NSObject>

/// 用户点击了右侧按钮
/// @param index cell所在序列号
- (void)ag_textButtonCell_buttonAction:(NSInteger)index;

@end

@interface MKAGTextButtonCell : MKBaseCell

@property (nonatomic, strong)MKAGTextButtonCellModel *dataModel;

@property (nonatomic, weak)id <MKAGTextButtonCellDelegate>delegate;

+ (MKAGTextButtonCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
