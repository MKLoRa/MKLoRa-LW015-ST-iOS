//
//  MKAGFilterRelationshipCell.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAGFilterRelationshipCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, assign)NSInteger dataListIndex;

@property (nonatomic, strong)NSArray *dataList;

@end

@protocol MKAGFilterRelationshipCellDelegate <NSObject>

- (void)ag_filterRelationshipChanged:(NSInteger)index dataListIndex:(NSInteger)dataListIndex;

@end

@interface MKAGFilterRelationshipCell : MKBaseCell

@property (nonatomic, strong)MKAGFilterRelationshipCellModel *dataModel;

@property (nonatomic, weak)id <MKAGFilterRelationshipCellDelegate>delegate;

+ (MKAGFilterRelationshipCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
