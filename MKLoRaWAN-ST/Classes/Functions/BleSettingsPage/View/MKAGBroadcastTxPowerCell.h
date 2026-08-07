//
//  MKAGBroadcastTxPowerCell.h
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/6/15.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAGBroadcastTxPowerCellModel : NSObject

/*
 0,   //RadioTxPower:-46dBm
 1,   //-40dBm
 2,   //-28dBm
 3,   //-22dBm
 4,   //-20dBm
 5,   //-18dBm
 6,   //-16dBm
 7,   //-14dBm
 8,   //-12dBm
 9,   //-10dBm
 10,  //-9dBm
 11,  //-8dBm
 12,  //-7dBm
 13,  //-6dBm
 14,  //-5dBm
 15,  //-4dBm
 16,  //-3dBm
 17,  //-2dBm
 18,  //-1dBm
 19,  //0dBm
 20,  //1dBm
 21,  //2dBm
 22,  //3dBm
 23,  //4dBm
 24,  //5dBm
 25,  //6dBm
 26,  //7dBm
 27,  //8dBm
 */
@property (nonatomic, assign)NSInteger txPowerValue;

@end

@protocol MKAGBroadcastTxPowerCellDelegate <NSObject>

/*
 0,   //RadioTxPower:-46dBm
 1,   //-40dBm
 2,   //-28dBm
 3,   //-22dBm
 4,   //-20dBm
 5,   //-18dBm
 6,   //-16dBm
 7,   //-14dBm
 8,   //-12dBm
 9,   //-10dBm
 10,  //-9dBm
 11,  //-8dBm
 12,  //-7dBm
 13,  //-6dBm
 14,  //-5dBm
 15,  //-4dBm
 16,  //-3dBm
 17,  //-2dBm
 18,  //-1dBm
 19,  //0dBm
 20,  //1dBm
 21,  //2dBm
 22,  //3dBm
 23,  //4dBm
 24,  //5dBm
 25,  //6dBm
 26,  //7dBm
 27,  //8dBm
 */
- (void)ag_txPowerValueChanged:(NSInteger)txPower;

@end

@interface MKAGBroadcastTxPowerCell : MKBaseCell

@property (nonatomic, weak)id <MKAGBroadcastTxPowerCellDelegate>delegate;

@property (nonatomic, strong)MKAGBroadcastTxPowerCellModel *dataModel;

+ (MKAGBroadcastTxPowerCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
