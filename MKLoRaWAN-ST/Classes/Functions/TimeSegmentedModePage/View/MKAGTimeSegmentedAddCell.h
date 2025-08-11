//
//  MKAGTimeSegmentedAddCell.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/11/21.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAGTimeSegmentedAddCellModel : NSObject

@property (nonatomic, copy)NSString *msg;

@end

@protocol MKAGTimeSegmentedAddCellDelegate <NSObject>

- (void)ag_timeSegmentedAddCell_addPressed;

@end

@interface MKAGTimeSegmentedAddCell : MKBaseCell

@property (nonatomic, strong)MKAGTimeSegmentedAddCellModel *dataModel;

@property (nonatomic, weak)id <MKAGTimeSegmentedAddCellDelegate>delegate;

+ (MKAGTimeSegmentedAddCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
