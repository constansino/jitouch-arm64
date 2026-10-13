//
//  JitouchPref.m
//  Jitouch
//
//  Copyright 2021 Supasorn Suwajanakorn and Sukolsak Sakshuwong. All rights reserved.
//  Modified work Copyright 2021 Aaron Kollasch. All rights reserved.
//

#import "JitouchPref.h"
#import "KeyTextField.h"
#import "KeyTextView.h"
#import "Settings.h"
#import "TrackpadTab.h"
#import "MagicMouseTab.h"
#import "RecognitionTab.h"
#import "JitouchLocalizations.h"
#import <Carbon/Carbon.h>

@implementation JitouchPref

CFMachPortRef eventTap;

#ifdef DEBUG
- (void)redirectLog
{
    NSString *pathForLog = [@"~/Library/Logs/com.jitouch.Jitouch.prefpane.log" stringByStandardizingPath];
    freopen([pathForLog cStringUsingEncoding:NSASCIIStringEncoding],"a+",stderr);
    NSLog(@"Jitouch prefPane opened");
}
#else
- (void)redirectLog
{
    return;
}
#endif

- (void)enUpdated {
    [trackpadTab enUpdated];
    [magicMouseTab enUpdated];
    [recognitionTab enUpdated];
    if (settingsSc) {
        [settingsSc setSelectedSegment:enAll];
    }
    if (enAll) {
        [sdClickSpeed setEnabled:YES];
        [sdSensitivity setEnabled:YES];
    } else {
        [sdClickSpeed setEnabled:NO];
        [sdSensitivity setEnabled:NO];
    }
}

- (IBAction)change:(id)sender {
    if (sender == scAll) {
        int value = (int)[sender selectedSegment];
        enAll = value;
        [Settings setKey:@"enAll" withInt:value];

        [self enUpdated];
        if (enAll) {
            [self loadJitouchLaunchAgent];
        }
    } else if (sender == cbShowIcon) {
        int value = [sender state] == NSControlStateValueOn ? 1: 0;
        [Settings setKey:@"ShowIcon" withInt:value];
        if (settingsCbIcon) {
            [settingsCbIcon setState:[sender state]];
        }
    } else if (sender == sdClickSpeed) {
        clickSpeed = 0.5 - [sender floatValue];
        [Settings setKey:@"ClickSpeed" withFloat:0.5 - [sender floatValue]];
    } else if (sender == sdSensitivity) {
        stvt = [sender floatValue];
        [Settings setKey:@"Sensitivity" withFloat:[sender floatValue]];
    } else if (sender == loggingMode) {
        logLevel = (int)[sender selectedTag];
        [Settings setKey:@"LogLevel" withInt:(int)[[sender selectedItem] tag]];
        if (settingsLogPop) {
            [settingsLogPop selectItemWithTag:logLevel];
        }
    }
    [Settings noteSettingsUpdated];
}

- (IBAction)changeLanguage:(id)sender {
    NSString *lang = [[sender selectedItem] representedObject];
    if (lang) {
        [Settings setKey:@"Language" with:lang];
        [Settings noteSettingsUpdated];
        [self updateLocalization];
    }
}

- (IBAction)settingsCbIconChanged:(id)sender {
    [cbShowIcon setState:[sender state]];
    [self change:cbShowIcon];
}

- (IBAction)settingsScChanged:(id)sender {
    [scAll setSelectedSegment:[sender selectedSegment]];
    [self change:scAll];
}

- (IBAction)settingsLogChanged:(id)sender {
    [loggingMode selectItemWithTag:[sender selectedTag]];
    [self change:loggingMode];
}

- (void)setupSettingsTab {
    if (settingsTabItem) return;

    NSRect contentRect = [mainTabView contentRect];
    settingsView = [[NSView alloc] initWithFrame:contentRect];

    // 1. Language Box
    settingsLangBox = [[NSBox alloc] initWithFrame:NSMakeRect(20, 245, 580, 110)];
    [settingsLangBox setBoxType:NSBoxPrimary];
    [settingsLangBox setTitle:[JitouchLocalizations localizedString:@"Interface Language"]];

    settingsLangLbl = [[NSTextField alloc] initWithFrame:NSMakeRect(20, 48, 90, 20)];
    [settingsLangLbl setStringValue:[JitouchLocalizations localizedString:@"Language:"]];
    [settingsLangLbl setBezeled:NO];
    [settingsLangLbl setDrawsBackground:NO];
    [settingsLangLbl setEditable:NO];
    [settingsLangLbl setSelectable:NO];
    [settingsLangLbl setFont:[NSFont boldSystemFontOfSize:13]];
    [[settingsLangBox contentView] addSubview:settingsLangLbl];

    settingsLangPopUp = [[NSPopUpButton alloc] initWithFrame:NSMakeRect(115, 45, 230, 26) pullsDown:NO];
    [settingsLangPopUp removeAllItems];
    NSArray *languages = [JitouchLocalizations supportedLanguages];
    for (NSDictionary *info in languages) {
        [settingsLangPopUp addItemWithTitle:[info objectForKey:@"native"]];
        [[settingsLangPopUp lastItem] setRepresentedObject:[info objectForKey:@"code"]];
    }
    NSString *savedLang = [settings objectForKey:@"Language"];
    if (!savedLang || [savedLang length] == 0) savedLang = @"auto";
    NSInteger selectedIndex = 0;
    for (NSInteger i = 0; i < [settingsLangPopUp numberOfItems]; i++) {
        if ([[[settingsLangPopUp itemAtIndex:i] representedObject] isEqualToString:savedLang]) {
            selectedIndex = i;
            break;
        }
    }
    [settingsLangPopUp selectItemAtIndex:selectedIndex];
    [settingsLangPopUp setTarget:self];
    [settingsLangPopUp setAction:@selector(changeLanguage:)];
    [[settingsLangBox contentView] addSubview:settingsLangPopUp];

    settingsLangDesc = [[NSTextField alloc] initWithFrame:NSMakeRect(117, 20, 450, 18)];
    [settingsLangDesc setStringValue:[JitouchLocalizations localizedString:@"Select interface language, changes take effect immediately"]];
    [settingsLangDesc setBezeled:NO];
    [settingsLangDesc setDrawsBackground:NO];
    [settingsLangDesc setEditable:NO];
    [settingsLangDesc setSelectable:NO];
    [settingsLangDesc setFont:[NSFont systemFontOfSize:[NSFont smallSystemFontSize]]];
    [settingsLangDesc setTextColor:[NSColor secondaryLabelColor]];
    [[settingsLangBox contentView] addSubview:settingsLangDesc];

    [settingsView addSubview:settingsLangBox];

    // 2. General Box
    settingsGeneralBox = [[NSBox alloc] initWithFrame:NSMakeRect(20, 130, 580, 105)];
    [settingsGeneralBox setBoxType:NSBoxPrimary];
    [settingsGeneralBox setTitle:[JitouchLocalizations localizedString:@"General Options"]];

    settingsCbIcon = [[NSButton alloc] initWithFrame:NSMakeRect(20, 46, 320, 22)];
    [settingsCbIcon setButtonType:NSButtonTypeSwitch];
    [settingsCbIcon setTitle:[JitouchLocalizations localizedString:@"Show Icon in Menu Bar"]];
    [settingsCbIcon setState:[cbShowIcon state]];
    [settingsCbIcon setTarget:self];
    [settingsCbIcon setAction:@selector(settingsCbIconChanged:)];
    [[settingsGeneralBox contentView] addSubview:settingsCbIcon];

    settingsGestureLbl = [[NSTextField alloc] initWithFrame:NSMakeRect(20, 15, 200, 20)];
    [settingsGestureLbl setStringValue:[JitouchLocalizations localizedString:@"Global Gesture Recognition:"]];
    [settingsGestureLbl setBezeled:NO];
    [settingsGestureLbl setDrawsBackground:NO];
    [settingsGestureLbl setEditable:NO];
    [settingsGestureLbl setSelectable:NO];
    [settingsGestureLbl setFont:[NSFont systemFontOfSize:13]];
    [[settingsGeneralBox contentView] addSubview:settingsGestureLbl];

    settingsSc = [[NSSegmentedControl alloc] initWithFrame:NSMakeRect(225, 12, 120, 26)];
    [settingsSc setSegmentCount:2];
    [settingsSc setLabel:[JitouchLocalizations localizedString:@"Off"] forSegment:0];
    [settingsSc setLabel:[JitouchLocalizations localizedString:@"On"] forSegment:1];
    [settingsSc setSelectedSegment:enAll];
    [settingsSc setTarget:self];
    [settingsSc setAction:@selector(settingsScChanged:)];
    [[settingsGeneralBox contentView] addSubview:settingsSc];

    [settingsView addSubview:settingsGeneralBox];

    // 3. Diagnostics & System Box
    settingsSysBox = [[NSBox alloc] initWithFrame:NSMakeRect(20, 15, 580, 105)];
    [settingsSysBox setBoxType:NSBoxPrimary];
    [settingsSysBox setTitle:[JitouchLocalizations localizedString:@"Diagnostics & System"]];

    settingsLogLbl = [[NSTextField alloc] initWithFrame:NSMakeRect(20, 46, 120, 20)];
    [settingsLogLbl setStringValue:[JitouchLocalizations localizedString:@"Logging Mode:"]];
    [settingsLogLbl setBezeled:NO];
    [settingsLogLbl setDrawsBackground:NO];
    [settingsLogLbl setEditable:NO];
    [settingsLogLbl setSelectable:NO];
    [settingsLogLbl setFont:[NSFont systemFontOfSize:13]];
    [[settingsSysBox contentView] addSubview:settingsLogLbl];

    settingsLogPop = [[NSPopUpButton alloc] initWithFrame:NSMakeRect(145, 43, 140, 26) pullsDown:NO];
    [settingsLogPop removeAllItems];
    [settingsLogPop addItemWithTitle:[JitouchLocalizations localizedString:@"Default"]];
    [[settingsLogPop lastItem] setTag:0];
    [settingsLogPop addItemWithTitle:[JitouchLocalizations localizedString:@"Quiet"]];
    [[settingsLogPop lastItem] setTag:-1];
    [settingsLogPop addItemWithTitle:[JitouchLocalizations localizedString:@"Info"]];
    [[settingsLogPop lastItem] setTag:1];
    [settingsLogPop addItemWithTitle:[JitouchLocalizations localizedString:@"Debug"]];
    [[settingsLogPop lastItem] setTag:2];
    [settingsLogPop selectItemWithTag:logLevel];
    [settingsLogPop setTarget:self];
    [settingsLogPop setAction:@selector(settingsLogChanged:)];
    [[settingsSysBox contentView] addSubview:settingsLogPop];

    BOOL trusted = AXIsProcessTrustedWithOptions(NULL);
    settingsA11yLbl = [[NSTextField alloc] initWithFrame:NSMakeRect(300, 46, 260, 20)];
    [settingsA11yLbl setBezeled:NO];
    [settingsA11yLbl setDrawsBackground:NO];
    [settingsA11yLbl setEditable:NO];
    [settingsA11yLbl setSelectable:NO];
    [settingsA11yLbl setFont:[NSFont systemFontOfSize:13]];
    if (trusted) {
        [settingsA11yLbl setStringValue:[NSString stringWithFormat:@"%@ %@", [JitouchLocalizations localizedString:@"Accessibility Status:"], [JitouchLocalizations localizedString:@"Authorized"]]];
        [settingsA11yLbl setTextColor:[NSColor systemGreenColor]];
    } else {
        [settingsA11yLbl setStringValue:[NSString stringWithFormat:@"%@ %@", [JitouchLocalizations localizedString:@"Accessibility Status:"], [JitouchLocalizations localizedString:@"Not Authorized"]]];
        [settingsA11yLbl setTextColor:[NSColor systemRedColor]];
    }
    [[settingsSysBox contentView] addSubview:settingsA11yLbl];

    settingsVerLbl = [[NSTextField alloc] initWithFrame:NSMakeRect(20, 14, 540, 18)];
    [settingsVerLbl setStringValue:[JitouchLocalizations localizedString:@"Version 3.0"]];
    [settingsVerLbl setBezeled:NO];
    [settingsVerLbl setDrawsBackground:NO];
    [settingsVerLbl setEditable:NO];
    [settingsVerLbl setSelectable:NO];
    [settingsVerLbl setFont:[NSFont systemFontOfSize:[NSFont smallSystemFontSize]]];
    [settingsVerLbl setTextColor:[NSColor secondaryLabelColor]];
    [[settingsSysBox contentView] addSubview:settingsVerLbl];

    [settingsView addSubview:settingsSysBox];

    settingsTabItem = [[NSTabViewItem alloc] initWithIdentifier:@"Settings"];
    [settingsTabItem setLabel:[JitouchLocalizations localizedString:@"Settings"]];
    [settingsTabItem setView:settingsView];

    NSInteger aboutIndex = [mainTabView indexOfTabViewItemWithIdentifier:@"About"];
    if (aboutIndex != NSNotFound) {
        [mainTabView insertTabViewItem:settingsTabItem atIndex:aboutIndex];
    } else {
        [mainTabView addTabViewItem:settingsTabItem];
    }
}

- (void)updateLocalization {
    NSString *savedLang = [settings objectForKey:@"Language"];
    if (!savedLang || [savedLang length] == 0) savedLang = @"auto";

    if (languageLabel) {
        [languageLabel setStringValue:[JitouchLocalizations localizedString:@"Language:"]];
    }
    if (languagePopUp && [languagePopUp numberOfItems] > 0) {
        [[languagePopUp itemAtIndex:0] setTitle:[JitouchLocalizations localizedString:@"Follow System"]];
        for (NSInteger i = 0; i < [languagePopUp numberOfItems]; i++) {
            if ([[[languagePopUp itemAtIndex:i] representedObject] isEqualToString:savedLang]) {
                [languagePopUp selectItemAtIndex:i];
                break;
            }
        }
    }

    [scAll setLabel:[JitouchLocalizations localizedString:@"Off"] forSegment:0];
    [scAll setLabel:[JitouchLocalizations localizedString:@"On"] forSegment:1];

    [cbShowIcon setTitle:[JitouchLocalizations localizedString:@"Show Icon in Menu Bar"]];

    NSView *bottomView = [cbShowIcon superview];
    for (NSView *v in [bottomView subviews]) {
        if ([v isKindOfClass:[NSTextField class]] && v != languageLabel) {
            NSTextField *tf = (NSTextField *)v;
            NSString *val = [tf stringValue];
            NSString *canonical = [JitouchLocalizations canonicalUIString:val];
            if (!canonical) canonical = val;
            if ([canonical isEqualToString:@"Tap Speed"] || [canonical isEqualToString:@"Slow"] ||
                [canonical isEqualToString:@"Fast"] || [canonical isEqualToString:@"Sensitivity"] ||
                [canonical isEqualToString:@"Soft"] || [canonical isEqualToString:@"Hard"]) {
                [tf setStringValue:[JitouchLocalizations localizedString:canonical]];
            }
        }
    }

    [sdClickSpeed setToolTip:[JitouchLocalizations localizedString:@"Determine how fast you need to tap fingers to perform actions"]];
    [sdSensitivity setToolTip:[JitouchLocalizations localizedString:@"Higher sensitivity means you need to tap the trackpad harder"]];

    for (NSTabViewItem *item in [mainTabView tabViewItems]) {
        NSString *ident = [item identifier];
        if ([ident isEqualToString:@"Trackpad"]) {
            [item setLabel:[JitouchLocalizations localizedString:@"Trackpad"]];
        } else if ([ident isEqualToString:@"Magic Mouse"]) {
            [item setLabel:[JitouchLocalizations localizedString:@"Magic Mouse"]];
        } else if ([ident isEqualToString:@"Characters"]) {
            [item setLabel:[JitouchLocalizations localizedString:@"Characters"]];
        } else if ([ident isEqualToString:@"Settings"]) {
            [item setLabel:[JitouchLocalizations localizedString:@"Settings"]];
        } else if ([ident isEqualToString:@"About"]) {
            [item setLabel:[JitouchLocalizations localizedString:@"About"]];
        }
    }

    if (settingsTabItem) {
        if (settingsLangBox) {
            [settingsLangBox setTitle:[JitouchLocalizations localizedString:@"Interface Language"]];
        }
        if (settingsLangLbl) {
            [settingsLangLbl setStringValue:[JitouchLocalizations localizedString:@"Language:"]];
        }
        if (settingsLangPopUp && [settingsLangPopUp numberOfItems] > 0) {
            [[settingsLangPopUp itemAtIndex:0] setTitle:[JitouchLocalizations localizedString:@"Follow System"]];
            for (NSInteger i = 0; i < [settingsLangPopUp numberOfItems]; i++) {
                if ([[[settingsLangPopUp itemAtIndex:i] representedObject] isEqualToString:savedLang]) {
                    [settingsLangPopUp selectItemAtIndex:i];
                    break;
                }
            }
        }
        if (settingsLangDesc) {
            [settingsLangDesc setStringValue:[JitouchLocalizations localizedString:@"Select interface language, changes take effect immediately"]];
        }
        if (settingsGeneralBox) {
            [settingsGeneralBox setTitle:[JitouchLocalizations localizedString:@"General Options"]];
        }
        if (settingsCbIcon) {
            [settingsCbIcon setTitle:[JitouchLocalizations localizedString:@"Show Icon in Menu Bar"]];
            [settingsCbIcon setState:[cbShowIcon state]];
        }
        if (settingsGestureLbl) {
            [settingsGestureLbl setStringValue:[JitouchLocalizations localizedString:@"Global Gesture Recognition:"]];
        }
        if (settingsSc) {
            [settingsSc setLabel:[JitouchLocalizations localizedString:@"Off"] forSegment:0];
            [settingsSc setLabel:[JitouchLocalizations localizedString:@"On"] forSegment:1];
            [settingsSc setSelectedSegment:enAll];
        }
        if (settingsSysBox) {
            [settingsSysBox setTitle:[JitouchLocalizations localizedString:@"Diagnostics & System"]];
        }
        if (settingsLogLbl) {
            [settingsLogLbl setStringValue:[JitouchLocalizations localizedString:@"Logging Mode:"]];
        }
        if (settingsLogPop) {
            for (NSMenuItem *item in [settingsLogPop itemArray]) {
                switch (item.tag) {
                    case 0: [item setTitle:[JitouchLocalizations localizedString:@"Default"]]; break;
                    case -1: [item setTitle:[JitouchLocalizations localizedString:@"Quiet"]]; break;
                    case 1: [item setTitle:[JitouchLocalizations localizedString:@"Info"]]; break;
                    case 2: [item setTitle:[JitouchLocalizations localizedString:@"Debug"]]; break;
                }
            }
            [settingsLogPop selectItemWithTag:logLevel];
        }
        if (settingsA11yLbl) {
            BOOL trusted = AXIsProcessTrustedWithOptions(NULL);
            if (trusted) {
                [settingsA11yLbl setStringValue:[NSString stringWithFormat:@"%@ %@", [JitouchLocalizations localizedString:@"Accessibility Status:"], [JitouchLocalizations localizedString:@"Authorized"]]];
                [settingsA11yLbl setTextColor:[NSColor systemGreenColor]];
            } else {
                [settingsA11yLbl setStringValue:[NSString stringWithFormat:@"%@ %@", [JitouchLocalizations localizedString:@"Accessibility Status:"], [JitouchLocalizations localizedString:@"Not Authorized"]]];
                [settingsA11yLbl setTextColor:[NSColor systemRedColor]];
            }
        }
        if (settingsVerLbl) {
            [settingsVerLbl setStringValue:[JitouchLocalizations localizedString:@"Version 3.0"]];
        }
    }

    if ([mainTabView indexOfTabViewItemWithIdentifier:@"About"] != NSNotFound) {
        NSView *aboutView = [[mainTabView tabViewItemAtIndex:[mainTabView indexOfTabViewItemWithIdentifier:@"About"]] view];
        for (NSView *v in [aboutView subviews]) {
            if ([v isKindOfClass:[NSTextField class]]) {
                NSTextField *tf = (NSTextField *)v;
                NSString *val = [tf stringValue];
                NSString *canonical = [JitouchLocalizations canonicalUIString:val];
                if (!canonical) canonical = val;
                if ([canonical isEqualToString:@"Logging Mode"]) {
                    [tf setStringValue:[JitouchLocalizations localizedString:@"Logging Mode"]];
                }
            }
        }
    }

    if (loggingMode) {
        for (NSMenuItem *item in [loggingMode itemArray]) {
            switch (item.tag) {
                case 0: [item setTitle:[JitouchLocalizations localizedString:@"Default"]]; break;
                case -1: [item setTitle:[JitouchLocalizations localizedString:@"Quiet"]]; break;
                case 1: [item setTitle:[JitouchLocalizations localizedString:@"Info"]]; break;
                case 2: [item setTitle:[JitouchLocalizations localizedString:@"Debug"]]; break;
            }
        }
    }

    if (trackpadTab && [trackpadTab respondsToSelector:@selector(updateLocalization)]) {
        [trackpadTab performSelector:@selector(updateLocalization)];
    }
    if (magicMouseTab && [magicMouseTab respondsToSelector:@selector(updateLocalization)]) {
        [magicMouseTab performSelector:@selector(updateLocalization)];
    }
    if (recognitionTab && [recognitionTab respondsToSelector:@selector(updateLocalization)]) {
        [recognitionTab performSelector:@selector(updateLocalization)];
    }
}

- (id)windowWillReturnFieldEditor:(NSWindow *)sender toObject:(id)anObject {
    if ([anObject isKindOfClass:[KeyTextField class]]) {
        if (!keyTextView) {
            keyTextView = [[KeyTextView alloc] init];
            [keyTextView setFieldEditor:YES];
        }
        return keyTextView;
    }
    return nil;
}

#pragma mark -

- (BOOL)jitouchIsRunning {
    NSArray *apps = [[NSWorkspace sharedWorkspace] runningApplications];
    for (NSRunningApplication *app in apps) {
        if ([app.bundleIdentifier isEqualToString:@"com.jitouch.Jitouch"])
            return YES;
    }
    return NO;
}

- (void)settingsUpdated:(NSNotification *)aNotification {
    NSDictionary *d = [aNotification userInfo];
    [Settings readSettings2:d];

    [scAll setSelectedSegment:enAll];
    if (settingsSc) {
        [settingsSc setSelectedSegment:enAll];
    }
    if (settingsCbIcon) {
        [settingsCbIcon setState:[[settings objectForKey:@"ShowIcon"] intValue]];
    }
    if (settingsLogPop) {
        [settingsLogPop selectItemWithTag:logLevel];
    }
    [self enUpdated];
    [self updateLocalization];
}


- (void)killAllJitouchs {
    NSString *script = @"killall Jitouch";
    NSArray *shArgs = [NSArray arrayWithObjects:@"-c", script, @"", nil];
    [NSTask launchedTaskWithLaunchPath:@"/bin/sh" arguments:shArgs];
}


static CGEventRef CGEventCallback(CGEventTapProxy proxy, CGEventType type, CGEventRef event, void *refcon) {
    if ([NSApp isActive] && [[[NSApp keyWindow] firstResponder] isKindOfClass:[KeyTextView class]]) {
        if (type == kCGEventKeyDown) {
            int64_t keyCode = CGEventGetIntegerValueField(event, kCGKeyboardEventKeycode);
            CGEventFlags flags = CGEventGetFlags(event);
            [(KeyTextView*)[[NSApp keyWindow] firstResponder] handleEventKeyCode:keyCode flags:flags];
            return NULL;
        } else if (type == kCGEventKeyUp) {
            return NULL;
        }
    }
    return event;
}

- (void)removeJitouchFromLoginItems{
    LSSharedFileListRef loginListRef = LSSharedFileListCreate(NULL, kLSSharedFileListSessionLoginItems, NULL);
    if (loginListRef) {
        // delete all shortcuts to jitouch in the login items
        UInt32 seedValue;
        NSArray *loginItemsArray = (NSArray *)LSSharedFileListCopySnapshot(loginListRef, &seedValue);
        for (id item in loginItemsArray) {
            LSSharedFileListItemRef itemRef = (LSSharedFileListItemRef)item;
            CFURLRef thePath;
            if (LSSharedFileListItemResolve(itemRef, 0, (CFURLRef*) &thePath, NULL) == noErr) {
                NSRange range = [[(NSURL*)thePath path] rangeOfString:@"Jitouch"];
                if (range.location != NSNotFound)
                    LSSharedFileListItemRemove(loginListRef, itemRef);
            }
        }
        [loginItemsArray release];
        CFRelease(loginListRef);
    }
}

- (NSString *)generateJitouchLaunchAgent {
    NSString *pathToUs = [[self bundle] bundlePath];
    NSString *programPath = [NSString stringWithFormat:@"%@/Contents/Resources/Jitouch.app/Contents/MacOS/Jitouch", pathToUs];
    NSString *appResourceMarker = @"/Contents/Resources/Jitouch.prefPane";
    NSRange embeddedRange = [pathToUs rangeOfString:appResourceMarker options:NSBackwardsSearch];
    if (embeddedRange.location != NSNotFound) {
        NSString *outerAppPath = [pathToUs substringToIndex:embeddedRange.location];
        programPath = [NSString stringWithFormat:@"%@/Contents/MacOS/Jitouch", outerAppPath];
    }
    NSString *home = NSHomeDirectory();
    NSString *launchAgentFmt = @"<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
"<!DOCTYPE plist PUBLIC \"-//Apple//DTD PLIST 1.0//EN\" \"http://www.apple.com/DTDs/PropertyList-1.0.dtd\">\n"
"<plist version=\"1.0\">\n"
"<dict>\n"
"    <key>Label</key>\n"
"    <string>com.jitouch.Jitouch.agent</string>\n"
"    <key>ProgramArguments</key>\n"
"    <array>\n"
"        <string>%@</string>\n"
"        <string>--background</string>\n"
"    </array>\n"
"    <key>RunAtLoad</key>\n"
"    <true/>\n"
"    <key>KeepAlive</key>\n"
"    <true/>\n"
"    <key>ProcessType</key>\n"
"    <string>Interactive</string>\n"
"    <key>StandardErrorPath</key>\n"
"    <string>%@/Library/Logs/com.jitouch.Jitouch.log</string>\n"
"    <key>StandardOutPath</key>\n"
"    <string>/dev/null</string>\n"
"    <key>Umask</key>\n"
"    <integer>63</integer>\n"
"</dict>\n"
"</plist>";
    NSString *launchAgent = [NSString stringWithFormat:launchAgentFmt, programPath, home];
    return launchAgent;
}

- (void)loadJitouchLaunchAgent {
    NSString *plistPath = [@"~/Library/LaunchAgents/com.jitouch.Jitouch.plist" stringByStandardizingPath];
    NSArray *loadArgs = [NSArray arrayWithObjects:@"load",
                         plistPath,
                         nil];
    NSTask *loadTask = [NSTask launchedTaskWithLaunchPath:@"/bin/launchctl" arguments:loadArgs];
    [loadTask waitUntilExit];
}

- (void)unloadJitouchLaunchAgent {
    NSString *plistPath = [@"~/Library/LaunchAgents/com.jitouch.Jitouch.plist" stringByStandardizingPath];
    NSArray *unloadArgs = [NSArray arrayWithObjects:@"unload",
                           plistPath,
                           nil];
    NSTask *unloadTask = [NSTask launchedTaskWithLaunchPath:@"/bin/launchctl" arguments:unloadArgs];
    [unloadTask waitUntilExit];
}

- (void)addJitouchLaunchAgent {
    NSString *launchAgent = [self generateJitouchLaunchAgent];
    NSString *plistPath = [@"~/Library/LaunchAgents/com.jitouch.Jitouch.plist" stringByStandardizingPath];
    NSString *launchAgentPath = [@"~/Library/LaunchAgents" stringByStandardizingPath];
    NSError *error = nil;
    NSFileManager *fm = [NSFileManager defaultManager];
    // exit if the LaunchAgent plist already matches
    if ([fm fileExistsAtPath:plistPath] &&
        [launchAgent isEqualToString:
         [NSString stringWithContentsOfFile:plistPath encoding:NSUTF8StringEncoding error:&error]
        ]) {
        return;
    }
    // create the LaunchAgents directory
    BOOL isDir;
    BOOL exists = [fm fileExistsAtPath:launchAgentPath isDirectory:&isDir];
    if (!exists) {
        error = nil;
        BOOL success = [fm createDirectoryAtPath:launchAgentPath withIntermediateDirectories:YES attributes:nil error:&error];
        if (!success && error) {
            NSLog(@"Error creating LaunchAgents directory at %@: %@", launchAgentPath, [error localizedDescription]);
        } else {
            NSLog(@"Created the LaunchAgents directory at %@", launchAgentPath);
        }
    } else if (!isDir) {
        NSLog(@"Error creating LaunchAgent at %@: ~/Library/LaunchAgents is not a directory.", plistPath);
    }
    // unload the LaunchAgent plist if it exists
    [self unloadJitouchLaunchAgent];

    // write the LaunchAgent plist
    error = nil;
    [launchAgent writeToFile:plistPath atomically:YES encoding:NSUTF8StringEncoding error:&error];
    if (error) {
        NSLog(@"Error creating LaunchAgent at %@: %@", plistPath, [error localizedDescription]);
    }
    else {
        NSLog(@"Updated LaunchAgent at %@", plistPath);
    }

    // in case an older Jitouch is still around
    [self removeJitouchFromLoginItems];
    [self killAllJitouchs];

    [self loadJitouchLaunchAgent];

    NSLog(@"Reloaded LaunchAgent at %@", plistPath);
}

- (void)mainViewDidLoad {
    [self redirectLog];
    isPrefPane = YES;
    [Settings loadSettings:self];

    [scAll setSelectedSegment:enAll];
    [cbShowIcon setState:[[settings objectForKey:@"ShowIcon"] intValue]];
    [sdClickSpeed setFloatValue:0.5-clickSpeed];
    [sdSensitivity setFloatValue:stvt];
    [loggingMode selectItemWithTag:logLevel];

    [self enUpdated];

    if (!languagePopUp) {
        NSView *bottomView = [cbShowIcon superview];
        languageLabel = [[NSTextField alloc] initWithFrame:NSMakeRect(145, 59, 60, 18)];
        [languageLabel setBezeled:NO];
        [languageLabel setDrawsBackground:NO];
        [languageLabel setEditable:NO];
        [languageLabel setSelectable:NO];
        [languageLabel setAlignment:NSTextAlignmentRight];
        [languageLabel setFont:[NSFont systemFontOfSize:[NSFont smallSystemFontSize]]];
        [languageLabel setTextColor:[NSColor labelColor]];
        [bottomView addSubview:languageLabel];

        languagePopUp = [[NSPopUpButton alloc] initWithFrame:NSMakeRect(208, 54, 118, 25) pullsDown:NO];
        [languagePopUp setBezelStyle:NSBezelStyleRounded];
        [languagePopUp setFont:[NSFont systemFontOfSize:[NSFont smallSystemFontSize]]];

        [languagePopUp removeAllItems];
        NSArray *languages = [JitouchLocalizations supportedLanguages];
        for (NSDictionary *info in languages) {
            [languagePopUp addItemWithTitle:[info objectForKey:@"native"]];
            [[languagePopUp lastItem] setRepresentedObject:[info objectForKey:@"code"]];
        }

        NSString *savedLang = [settings objectForKey:@"Language"];
        if (!savedLang || [savedLang length] == 0) savedLang = @"auto";
        NSInteger selectedIndex = 0;
        for (NSInteger i = 0; i < [languagePopUp numberOfItems]; i++) {
            if ([[[languagePopUp itemAtIndex:i] representedObject] isEqualToString:savedLang]) {
                selectedIndex = i;
                break;
            }
        }
        [languagePopUp selectItemAtIndex:selectedIndex];

        [languagePopUp setTarget:self];
        [languagePopUp setAction:@selector(changeLanguage:)];
        [bottomView addSubview:languagePopUp];
    }

    [self setupSettingsTab];
    [self updateLocalization];

    [[NSDistributedNotificationCenter defaultCenter] addObserver: self
                                                        selector: @selector(settingsUpdated:)
                                                            name: @"My Notification2"
                                                          object: @"com.jitouch.Jitouch.PrefpaneTarget2"];


    BOOL running = [self jitouchIsRunning];
    if (running && hasPreviousVersion) {
        [self killAllJitouchs];
        running = NO;
    }
    [self addJitouchLaunchAgent];


    NSInteger tabIndex;
    if ([settings objectForKey:@"LastTab"] && (tabIndex=[mainTabView indexOfTabViewItemWithIdentifier:[settings objectForKey:@"LastTab"]]) != NSNotFound) {
        [mainTabView selectTabViewItemAtIndex:tabIndex];
    } else {
        CFMutableDictionaryRef matchingDict = IOServiceNameMatching("AppleUSBMultitouchDriver");
        io_registry_entry_t service = (io_registry_entry_t)IOServiceGetMatchingService(kIOMasterPortDefault, matchingDict);
        if (service) {
            [mainTabView selectTabViewItemWithIdentifier:@"Trackpad"];
        } else {
            [mainTabView selectTabViewItemWithIdentifier:@"Magic Mouse"];
        }
    }

    mainView = [self mainView];

}

- (void)willSelect {
    BOOL trusted = AXIsProcessTrustedWithOptions((CFDictionaryRef)@{(id)kAXTrustedCheckOptionPrompt: @(YES)});

    if (trusted && !eventKeyboard) {
        CGEventMask eventMask = CGEventMaskBit(kCGEventKeyDown) | CGEventMaskBit(kCGEventKeyUp);
        eventKeyboard = CGEventTapCreate(kCGSessionEventTap, kCGHeadInsertEventTap, 0, eventMask, CGEventCallback, NULL);

        CGEventTapEnable(eventKeyboard, false);
        CFRunLoopSourceRef runLoopSource = CFMachPortCreateRunLoopSource( kCFAllocatorDefault, eventKeyboard, 0);
        CFRunLoopAddSource(CFRunLoopGetMain(), runLoopSource, kCFRunLoopCommonModes);
    }
}

- (void)willUnselect {
    [trackpadTab willUnselect];
    [magicMouseTab willUnselect];
    [recognitionTab willUnselect];
}

- (void)tabView:(NSTabView *)tabView didSelectTabViewItem:(NSTabViewItem *)tabViewItem {
    [Settings setKey:@"LastTab" with:[tabViewItem identifier]];
    [settings setObject:[tabViewItem identifier] forKey:@"LastTab"];
}

@end
