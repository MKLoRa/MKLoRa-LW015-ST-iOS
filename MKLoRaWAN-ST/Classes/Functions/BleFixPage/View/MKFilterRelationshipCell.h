//
//  MKFilterRelationshipCell.h
//  MKFilterPagesModule
//
//  Created by aa on 2025/6/10.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import "MKBaseCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKFilterRelationshipCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, assign)NSInteger dataListIndex;

@property (nonatomic, strong)NSArray *dataList;

@end

@protocol MKFilterRelationshipCellDelegate <NSObject>

- (void)mk_filterRelationshipChanged:(NSInteger)index dataListIndex:(NSInteger)dataListIndex;

@end

@interface MKFilterRelationshipCell : MKBaseCell

@property (nonatomic, strong)MKFilterRelationshipCellModel *dataModel;

@property (nonatomic, weak)id <MKFilterRelationshipCellDelegate>delegate;

+ (MKFilterRelationshipCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
