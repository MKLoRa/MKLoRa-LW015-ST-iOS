//
//  MKAGTiltDetectionAngleCell.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2026/8/6.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAGTiltDetectionAngleCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, copy)NSString *value;

@end

@protocol MKAGTiltDetectionAngleCellDelegate <NSObject>

- (void)ag_tiltDetectionAngleCell_valueChanged:(NSInteger)index value:(NSString *)value;

@end

@interface MKAGTiltDetectionAngleCell : MKBaseCell

@property (nonatomic, strong)MKAGTiltDetectionAngleCellModel *dataModel;

@property (nonatomic, weak)id <MKAGTiltDetectionAngleCellDelegate>delegate;

+ (MKAGTiltDetectionAngleCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
