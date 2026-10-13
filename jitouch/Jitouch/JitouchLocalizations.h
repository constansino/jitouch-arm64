//
//  JitouchLocalizations.h
//  Jitouch
//
//  Copyright 2026 Jitouch. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface JitouchLocalizations : NSObject

+ (NSString *)currentLanguage;
+ (void)setLanguage:(NSString *)language;
+ (BOOL)isChinese;

+ (NSArray<NSDictionary<NSString *, NSString *> *> *)supportedLanguages;

+ (NSString *)localizedString:(NSString *)key;
+ (NSString *)localizedGestureName:(NSString *)gesture;
+ (NSString *)localizedActionName:(NSString *)action;

+ (NSString *)canonicalActionName:(NSString *)localizedAction;
+ (NSString *)canonicalGestureName:(NSString *)localizedGesture;
+ (NSString *)canonicalUIString:(NSString *)localizedUI;

+ (BOOL)isScriptPath:(NSString *)path;

@end
