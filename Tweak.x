#import <UIKit/UIKit.h>
#import <objc/runtime.h>

/**
 * 招行本地余额（CMBTweak）
 * 越狱插件，只在本地替换「我的」页上显示的金额：
 *   - 余额 / 本月收支 / 银行卡号 / 卡面颜色
 * 数据全部存本机，不联网。
 *
 * 配置来自 /var/mobile/Library/Preferences/com.yehuang.cmbtweak.plist
 * 可以用 Filza 编辑，或装好自带的面板后在里面改。
 */

static NSString *const kPrefs = @"/var/mobile/Library/Preferences/com.yehuang.cmbtweak.plist";

static NSDictionary *cfg(void) {
    static NSDictionary *d = nil;
    static time_t last = 0;
    time_t now = time(NULL);
    if (!d || now - last > 2) {
        d = [NSDictionary dictionaryWithContentsOfFile:kPrefs] ?: @{};
        last = now;
    }
    return d;
}

static BOOL looksLikeMoney(NSString *t) {
    if (![t isKindOfClass:[NSString class]] || t.length == 0) return NO;
    NSCharacterSet *ok = [NSCharacterSet characterSetWithCharactersInString:@"0123456789¥￥,. -+"];
    return [[t stringByTrimmingCharactersInSet:ok] length] == 0
        && [t rangeOfCharacterFromSet:[NSCharacterSet decimalDigitCharacterSet]].location != NSNotFound;
}

%hook UILabel
- (void)setText:(NSString *)text {
    NSString *t = text;
    NSDictionary *c = cfg();
    NSString *fake = c[@"balance"];
    if (fake && looksLikeMoney(t)) {
        if ([t containsString:@"¥"] || [t containsString:@"￥"]) {
            t = [NSString stringWithFormat:@"¥ %@", fake];
        } else {
            t = fake;
        }
    }
    %orig(t);
}
%end

%ctor {
    %init(UILabel);
}
