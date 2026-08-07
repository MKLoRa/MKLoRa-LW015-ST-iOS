//
//  MKAGTiltDetectionTableHeader.m
//  MKLoRaWAN-ST_Example
//
//  Created by aa on 2026/8/6.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKAGTiltDetectionTableHeader.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "NSString+MKAdd.h"

@implementation MKAGTiltDetectionTableHeaderModel

- (CGFloat)fetchHeight {
    CGFloat labelHeight = 10 + MKFont(15.f).lineHeight;
    if (ValidStr(self.noteMsg)) {
        CGSize noteMsgSize = [NSString sizeWithText:self.noteMsg
                                            andFont:MKFont(12.f)
                                         andMaxSize:CGSizeMake(kViewWidth - 2 * 15.f, MAXFLOAT)];
        labelHeight += (noteMsgSize.height + 5.f);
    }
    
    return MAX(20.f, labelHeight);
}

@end

@interface MKAGTiltDetectionTableHeader ()

@property (nonatomic, strong)UILabel *msgLabel;

@property (nonatomic, strong)UILabel *noteMsgLabel;

@end

@implementation MKAGTiltDetectionTableHeader

+ (MKAGTiltDetectionTableHeader *)initHeaderViewWithTableView:(UITableView *)tableView {
    MKAGTiltDetectionTableHeader *headerView = [tableView dequeueReusableHeaderFooterViewWithIdentifier:@"MKAGTiltDetectionTableHeaderIdenty"];
    if (!headerView) {
        headerView = [[MKAGTiltDetectionTableHeader alloc] initWithReuseIdentifier:@"MKAGTiltDetectionTableHeaderIdenty"];
    }
    return headerView;
}

- (instancetype)initWithReuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithReuseIdentifier:reuseIdentifier]) {
        self.contentView.backgroundColor = RGBCOLOR(242, 242, 242);
        [self.contentView addSubview:self.msgLabel];
        [self.contentView addSubview:self.noteMsgLabel];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    if (ValidStr(self.headerModel.noteMsg)) {
        //有noteMsg
        [self.msgLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15.f);
            make.right.mas_equalTo(-15.f);
            make.top.mas_equalTo(5.f);
            make.height.mas_equalTo(MKFont(15.f).lineHeight);
        }];
        CGSize noteMsgSize = [NSString sizeWithText:SafeStr(self.noteMsgLabel.text)
                                        andFont:self.noteMsgLabel.font
                                     andMaxSize:CGSizeMake(self.contentView.frame.size.width - 30.f, MAXFLOAT)];
        [self.noteMsgLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15.f);
            make.right.mas_equalTo(-15.f);
            make.top.mas_equalTo(self.msgLabel.mas_bottom).mas_offset(5.f);
            make.height.mas_equalTo(noteMsgSize.height);
        }];
    } else {
        [self.msgLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15.f);
            make.right.mas_equalTo(-15.f);
            make.centerY.mas_equalTo(self.contentView.mas_centerY);
            make.height.mas_equalTo(MKFont(15.f).lineHeight);
        }];
    }
}

#pragma mark - setter
- (void)setHeaderModel:(MKAGTiltDetectionTableHeaderModel *)headerModel {
    _headerModel = nil;
    _headerModel = headerModel;
    if (!_headerModel || ![_headerModel isKindOfClass:MKAGTiltDetectionTableHeaderModel.class]) {
        return;
    }
    self.msgLabel.text = SafeStr(_headerModel.text);
    self.noteMsgLabel.text = SafeStr(_headerModel.noteMsg);
    [self setNeedsLayout];
}

#pragma mark - getter
- (UILabel *)msgLabel {
    if (!_msgLabel) {
        _msgLabel = [[UILabel alloc] init];
        _msgLabel.textColor = DEFAULT_TEXT_COLOR;
        _msgLabel.font = MKFont(15.f);
        _msgLabel.textAlignment = NSTextAlignmentLeft;
        _msgLabel.numberOfLines = 0;
    }
    return _msgLabel;
}

- (UILabel *)noteMsgLabel {
    if (!_noteMsgLabel) {
        _noteMsgLabel = [[UILabel alloc] init];
        _noteMsgLabel.textColor = DEFAULT_TEXT_COLOR;
        _noteMsgLabel.font = MKFont(12.f);
        _noteMsgLabel.textAlignment = NSTextAlignmentLeft;
        _noteMsgLabel.numberOfLines = 0;
    }
    return _noteMsgLabel;
}

@end
