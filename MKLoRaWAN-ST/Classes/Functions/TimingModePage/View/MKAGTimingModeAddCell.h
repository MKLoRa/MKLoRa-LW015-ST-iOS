//
//  MKAGTimingModeAddCell.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAGTimingModeAddCellModel : NSObject

@property (nonatomic, copy)NSString *msg;

@end

@protocol MKAGTimingModeAddCellDelegate <NSObject>

- (void)ag_addButtonPressed;

@end

@interface MKAGTimingModeAddCell : MKBaseCell

@property (nonatomic, strong)MKAGTimingModeAddCellModel *dataModel;

@property (nonatomic, weak)id <MKAGTimingModeAddCellDelegate>delegate;

+ (MKAGTimingModeAddCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
