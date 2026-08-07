//
//  MKAGBroadcastTxPowerCell.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2021/6/15.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAGBroadcastTxPowerCell.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "NSString+MKAdd.h"

#import "MKCustomUIAdopter.h"
#import "MKSlider.h"

@implementation MKAGBroadcastTxPowerCellModel
@end

@interface MKAGBroadcastTxPowerCell ()

@property (nonatomic, strong)UILabel *msgLabel;

@property (nonatomic, strong)UILabel *noteLabel;

@property (nonatomic, strong)UILabel *valueLabel;

@property (nonatomic, strong)MKSlider *slider;

@end

@implementation MKAGBroadcastTxPowerCell

+ (MKAGBroadcastTxPowerCell *)initCellWithTableView:(UITableView *)tableView {
    MKAGBroadcastTxPowerCell *cell = [tableView dequeueReusableCellWithIdentifier:@"MKAGBroadcastTxPowerCellIdenty"];
    if (!cell) {
        cell = [[MKAGBroadcastTxPowerCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"MKAGBroadcastTxPowerCellIdenty"];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self.contentView addSubview:self.msgLabel];
        [self.contentView addSubview:self.noteLabel];
        [self.contentView addSubview:self.valueLabel];
        [self.contentView addSubview:self.slider];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.msgLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(10.f);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    CGSize noteSize = [NSString sizeWithText:self.noteLabel.text
                                     andFont:self.noteLabel.font
                                  andMaxSize:CGSizeMake(kViewWidth - 2 * 15.f, MAXFLOAT)];
    [self.noteLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.msgLabel.mas_bottom).mas_offset(5.f);
        make.height.mas_equalTo(noteSize.height);
    }];
    [self.slider mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(self.valueLabel.mas_left).mas_offset(-5.f);
        make.top.mas_equalTo(self.noteLabel.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(10.f);
    }];
    [self.valueLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15.f);
        make.width.mas_equalTo(60.f);
        make.centerY.mas_equalTo(self.slider.mas_centerY);
        make.height.mas_equalTo(MKFont(12.f).lineHeight);
    }];
}

#pragma mark - event method
- (void)txPowerSliderValueChanged {
    self.valueLabel.text = [self txPowerValueText:self.slider.value];
    if ([self.delegate respondsToSelector:@selector(ag_txPowerValueChanged:)]) {
        [self.delegate ag_txPowerValueChanged:(NSInteger)self.slider.value];
    }
}

#pragma mark - private method
- (NSString *)txPowerValueText:(float)sliderValue {
    NSInteger index = (NSInteger)sliderValue;
    NSArray *txPowerValues = @[
        @"-46dBm", @"-40dBm", @"-28dBm", @"-22dBm", @"-20dBm", @"-18dBm",
        @"-16dBm", @"-14dBm", @"-12dBm", @"-10dBm", @"-9dBm", @"-8dBm",
        @"-7dBm", @"-6dBm", @"-5dBm", @"-4dBm", @"-3dBm", @"-2dBm",
        @"-1dBm", @"0dBm", @"1dBm", @"2dBm", @"3dBm", @"4dBm",
        @"5dBm", @"6dBm", @"7dBm", @"8dBm"
    ];
    if (index >= 0 && index < txPowerValues.count) {
        return txPowerValues[index];
    }
    return @"0dBm";
}

#pragma mark - setter
- (void)setDataModel:(MKAGBroadcastTxPowerCellModel *)dataModel {
    _dataModel = nil;
    _dataModel = dataModel;
    if (!_dataModel) {
        return;
    }
    self.slider.value = _dataModel.txPowerValue;
    self.valueLabel.text = [self txPowerValueText:self.slider.value];
}

#pragma mark - getter
- (UILabel *)msgLabel {
    if (!_msgLabel) {
        _msgLabel = [[UILabel alloc] init];
        _msgLabel.textAlignment = NSTextAlignmentLeft;
        _msgLabel.font = MKFont(15.f);
        _msgLabel.textColor = DEFAULT_TEXT_COLOR;
        _msgLabel.text = @"Tx Power";
    }
    return _msgLabel;
}

- (UILabel *)noteLabel {
    if (!_noteLabel) {
        _noteLabel = [[UILabel alloc] init];
        _noteLabel.font = MKFont(13.f);
        _noteLabel.textColor = RGBCOLOR(223, 223, 223);
        _noteLabel.textAlignment = NSTextAlignmentLeft;
        _noteLabel.text = @"(-46,-40,-28,-22,-20,-18,-16,-14,-12,-10,-9,-8,-7,-6,-5,-4,-3,-2,-1,0,1,2,3,4,5,6,7,8)";
        _noteLabel.numberOfLines = 0;
    }
    return _noteLabel;
}

- (MKSlider *)slider {
    if (!_slider) {
        _slider = [[MKSlider alloc] init];
        _slider.maximumValue = 27.0;
        _slider.minimumValue = 0.f;
        _slider.value = 19.f; // 默认0dBm
        [_slider addTarget:self
                    action:@selector(txPowerSliderValueChanged)
          forControlEvents:UIControlEventValueChanged];
    }
    return _slider;
}

- (UILabel *)valueLabel {
    if (!_valueLabel) {
        _valueLabel = [[UILabel alloc] init];
        _valueLabel.textColor = DEFAULT_TEXT_COLOR;
        _valueLabel.textAlignment = NSTextAlignmentLeft;
        _valueLabel.font = MKFont(11.f);
        _valueLabel.text = @"0dBm";
    }
    return _valueLabel;
}

@end
