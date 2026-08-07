//
//  MKAGTiltDetectionAngleCell.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2026/8/6.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKAGTiltDetectionAngleCell.h"

#import "Masonry.h"

#import "MKMacroDefines.h"

@implementation MKAGTiltDetectionAngleCellModel
@end

@interface MKAGTiltDetectionAngleCell () <UITextFieldDelegate>

@property (nonatomic, strong)UILabel *msgLabel;

@property (nonatomic, strong)UITextField *textField;

@property (nonatomic, strong)UILabel *unitLabel;

@end

@implementation MKAGTiltDetectionAngleCell

+ (MKAGTiltDetectionAngleCell *)initCellWithTableView:(UITableView *)tableView {
    MKAGTiltDetectionAngleCell *cell = [tableView dequeueReusableCellWithIdentifier:@"MKAGTiltDetectionAngleCellIdenty"];
    if (!cell) {
        cell = [[MKAGTiltDetectionAngleCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"MKAGTiltDetectionAngleCellIdenty"];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self.contentView addSubview:self.msgLabel];
        [self.contentView addSubview:self.textField];
        [self.contentView addSubview:self.unitLabel];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.msgLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(self.textField.mas_left).mas_offset(-15.f);
        make.centerY.mas_equalTo(self.contentView.mas_centerY);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    [self.unitLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15.f);
        make.width.mas_equalTo(20.f);
        make.centerY.mas_equalTo(self.contentView.mas_centerY);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    [self.textField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.unitLabel.mas_left).mas_offset(-10.f);
        make.width.mas_equalTo(80.f);
        make.centerY.mas_equalTo(self.contentView.mas_centerY);
        make.height.mas_equalTo(30.f);
    }];
}

#pragma mark - UITextFieldDelegate
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    // 获取当前文本
    NSString *currentText = textField.text ?: @"";
    NSString *newText = [currentText stringByReplacingCharactersInRange:range withString:string];
    
    // 允许删除（空字符串）
    if (newText.length == 0) {
        return YES;
    }
    
    // 允许输入负号，但只能出现在开头
    if ([string isEqualToString:@"-"]) {
        if (range.location == 0 && ![currentText containsString:@"-"]) {
            return YES;
        }
        return NO;
    }
    
    // 只允许输入数字
    NSCharacterSet *numberSet = [NSCharacterSet decimalDigitCharacterSet];
    for (NSInteger i = 0; i < string.length; i++) {
        unichar c = [string characterAtIndex:i];
        if (![numberSet characterIsMember:c]) {
            return NO;
        }
    }
    
    // 检查是否在有效范围内
    NSInteger value = [newText integerValue];
    if (value < -90 || value > 90) {
        return NO;
    }
    
    // 检查数字长度，最大3位（如：-90 ~ 90）
    NSString *numberStr = [newText stringByReplacingOccurrencesOfString:@"-" withString:@""];
    if (numberStr.length > 3) {
        return NO;
    }
    
    return YES;
}

- (void)textFieldDidEndEditing:(UITextField *)textField {
    // 结束编辑时验证并修正值
    NSString *text = textField.text ?: @"";
    if (text.length == 0 || [text isEqualToString:@"-"]) {
        textField.text = @"0";
    } else {
        NSInteger value = [text integerValue];
        if (value < -90) {
            textField.text = @"-90";
        } else if (value > 90) {
            textField.text = @"90";
        }
    }
    
    // 触发回调
    if ([self.delegate respondsToSelector:@selector(ag_tiltDetectionAngleCell_valueChanged:value:)]) {
        [self.delegate ag_tiltDetectionAngleCell_valueChanged:self.dataModel.index value:textField.text];
    }
}

- (void)textFieldDidChange:(UITextField *)textField {
    // 实时输入时触发回调
    NSString *text = textField.text ?: @"";
    if (text.length == 0) {
        return;
    }
    
    // 只对有效数字触发回调，避免负号单独触发
    NSCharacterSet *numberSet = [NSCharacterSet decimalDigitCharacterSet];
    NSInteger digitCount = 0;
    for (NSInteger i = 0; i < text.length; i++) {
        unichar c = [text characterAtIndex:i];
        if ([numberSet characterIsMember:c]) {
            digitCount++;
        }
    }
    
    if (digitCount > 0 && [self.delegate respondsToSelector:@selector(ag_tiltDetectionAngleCell_valueChanged:value:)]) {
        [self.delegate ag_tiltDetectionAngleCell_valueChanged:self.dataModel.index value:text];
    }
}

#pragma mark - setter
- (void)setDataModel:(MKAGTiltDetectionAngleCellModel *)dataModel {
    _dataModel = nil;
    _dataModel = dataModel;
    if (!_dataModel) {
        return;
    }
    self.msgLabel.text = SafeStr(_dataModel.msg);
    self.textField.text = SafeStr(_dataModel.value);
}

#pragma mark - getter
- (UILabel *)msgLabel {
    if (!_msgLabel) {
        _msgLabel = [[UILabel alloc] init];
        _msgLabel.textColor = DEFAULT_TEXT_COLOR;
        _msgLabel.textAlignment = NSTextAlignmentLeft;
        _msgLabel.font = MKFont(15.f);
    }
    return _msgLabel;
}

- (UITextField *)textField {
    if (!_textField) {
        _textField = [[UITextField alloc] init];
        _textField.textColor = DEFAULT_TEXT_COLOR;
        _textField.font = MKFont(15.f);
        _textField.textAlignment = NSTextAlignmentCenter;
        _textField.placeholder = @"-90~90";
        _textField.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        _textField.delegate = self;
        
        _textField.layer.masksToBounds = YES;
        _textField.layer.borderWidth = 0.5f;
        _textField.layer.borderColor = RGBCOLOR(162, 162, 162).CGColor;
        _textField.layer.cornerRadius = 6.f;
        
        // 添加输入变化监听
        [_textField addTarget:self
                       action:@selector(textFieldDidChange:)
             forControlEvents:UIControlEventEditingChanged];
    }
    return _textField;
}

- (UILabel *)unitLabel {
    if (!_unitLabel) {
        _unitLabel = [[UILabel alloc] init];
        _unitLabel.textColor = DEFAULT_TEXT_COLOR;
        _unitLabel.textAlignment = NSTextAlignmentRight;
        _unitLabel.font = MKFont(15.f);
        _unitLabel.text = @"°";
    }
    return _unitLabel;
}

@end
