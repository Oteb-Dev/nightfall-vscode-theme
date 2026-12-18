#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, ThemeMode) {
    ThemeModeDark,
    ThemeModeHighContrast,
};

@protocol ThemeRenderable <NSObject>
- (NSString *)renderWithPrefix:(NSString *)prefix;
@end

@interface ThemeColor<__covariant ObjectType> : NSObject <ThemeRenderable, NSCopying>
@property (nonatomic, copy, readonly) NSString *name;
@property (nonatomic, strong, readonly) ObjectType value;
@property (nonatomic, assign) ThemeMode mode;
- (instancetype)initWithName:(NSString *)name value:(ObjectType)value NS_DESIGNATED_INITIALIZER;
- (instancetype)init NS_UNAVAILABLE;
@end

@implementation ThemeColor

- (instancetype)initWithName:(NSString *)name value:(id)value {
    self = [super init];

    if (self) {
        _name = [name copy];
        _value = value;
        _mode = ThemeModeDark;
    }

    return self;
}

- (NSString *)renderWithPrefix:(NSString *)prefix {
    return [NSString stringWithFormat:@"%@: %@ = %@", prefix, self.name, self.value];
}

- (id)copyWithZone:(NSZone *)zone {
    return [[[self class] allocWithZone:zone] initWithName:self.name value:self.value];
}

@end

@interface ThemeColor (DebugDescription)
- (NSString *)debugSummary;
@end

@implementation ThemeColor (DebugDescription)
- (NSString *)debugSummary {
    return [NSString stringWithFormat:@"<%@: %@>", self.name, self.value];
}
@end

int main(void) {
    @autoreleasepool {
        NSArray<ThemeColor<NSString *> *> *colors = @[
            [[ThemeColor alloc] initWithName:@"background" value:@"#11131B"],
            [[ThemeColor alloc] initWithName:@"accent" value:@"#7DD3FC"],
        ];

        [colors enumerateObjectsUsingBlock:^(ThemeColor<NSString *> *color, NSUInteger index, BOOL *stop) {
            NSLog(@"%lu %@ %@", (unsigned long)index, [color renderWithPrefix:@"Nightfall"], color.debugSummary);

            if (index > 10) *stop = YES;
        }];

        SEL selector = @selector(renderWithPrefix:);
        NSLog(@"Selector: %@", NSStringFromSelector(selector));
    }
    return 0;
}

NS_ASSUME_NONNULL_END
