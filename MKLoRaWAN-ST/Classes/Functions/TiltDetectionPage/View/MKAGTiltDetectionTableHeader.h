//
//  MKAGTiltDetectionTableHeader.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2026/8/6.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAGTiltDetectionTableHeaderModel : NSObject

/// msg内容
@property (nonatomic, copy)NSString *text;

/// noteMsg内容
@property (nonatomic, copy)NSString *noteMsg;

/// 最小20.f
- (CGFloat)fetchHeight;

@end

@interface MKAGTiltDetectionTableHeader : UITableViewHeaderFooterView

@property (nonatomic, strong)MKAGTiltDetectionTableHeaderModel *headerModel;

+ (MKAGTiltDetectionTableHeader *)initHeaderViewWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
