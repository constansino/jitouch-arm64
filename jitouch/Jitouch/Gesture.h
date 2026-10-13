//
//  Gesture.h
//  Jitouch
//
//  Copyright 2021 Supasorn Suwajanakorn and Sukolsak Sakshuwong. All rights reserved.
//

#import <Cocoa/Cocoa.h>

@interface Gesture : NSObject

- (id)init;

- (void)reload;
- (void)systemWillSleep;
- (void)systemDidWake;
- (void)ensureEventTapActive;

@end

void turnOffGestures(void);
