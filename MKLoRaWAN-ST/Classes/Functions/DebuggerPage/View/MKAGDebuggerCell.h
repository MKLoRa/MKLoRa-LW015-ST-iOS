//
//  MKAGDebuggerCell.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/12/29.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAGDebuggerCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *timeMsg;

@property (nonatomic, assign)BOOL selected;

@property (nonatomic, copy)NSString *logInfo;

@end

@protocol MKAGDebuggerCellDelegate <NSObject>

- (void)ag_debuggerCellSelectedChanged:(NSInteger)index selected:(BOOL)selected;

@end

@interface MKAGDebuggerCell : MKBaseCell

@property (nonatomic, strong)MKAGDebuggerCellModel *dataModel;

@property (nonatomic, weak)id <MKAGDebuggerCellDelegate>delegate;

+ (MKAGDebuggerCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
