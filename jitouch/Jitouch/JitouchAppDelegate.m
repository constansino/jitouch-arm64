//
//  JitouchAppDelegate.m
//  Jitouch
//
//  Copyright 2021 Supasorn Suwajanakorn and Sukolsak Sakshuwong. All rights reserved.
//  Modified work Copyright 2021 Aaron Kollasch. All rights reserved.
//

#import "JitouchAppDelegate.h"
#import "Settings.h"
#import "Gesture.h"
#import "CursorWindow.h"
#import <Carbon/Carbon.h>
#import <CoreFoundation/CFPreferences.h>
#import "SystemPreferences.h"
#import "JitouchLocalizations.h"

CursorWindow *cursorWindow;
CGKeyCode keyMap[128]; // for dvorak support

@implementation JitouchAppDelegate

@synthesize window;

- (void)unloadJitouchLaunchAgent {
    NSString *plistPath = [@"~/Library/LaunchAgents/com.jitouch.Jitouch.plist" stringByStandardizingPath];
    NSArray *unloadArgs = [NSArray arrayWithObjects:@"unload",
                           plistPath,
                           nil];
    NSTask *unloadTask = [NSTask launchedTaskWithLaunchPath:@"/bin/launchctl" arguments:unloadArgs];
    [unloadTask waitUntilExit];
}

- (NSString *)generateJitouchLaunchAgent {
    NSString *pathToExecutable = [[[NSBundle mainBundle] executablePath] stringByStandardizingPath];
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
    return [NSString stringWithFormat:launchAgentFmt, pathToExecutable, home];
}

- (BOOL)isRunningFromApplicationsFolder {
    NSString *bundlePath = [[[NSBundle mainBundle] bundlePath] stringByStandardizingPath];
    NSString *userApplications = [[NSHomeDirectory() stringByAppendingPathComponent:@"Applications"] stringByAppendingString:@"/"];
    return [bundlePath hasPrefix:@"/Applications/"] || [bundlePath hasPrefix:userApplications];
}

- (void)ensureJitouchLaunchAgent {
    if (![self isRunningFromApplicationsFolder])
        return;

    NSString *launchAgent = [self generateJitouchLaunchAgent];
    NSString *plistPath = [@"~/Library/LaunchAgents/com.jitouch.Jitouch.plist" stringByStandardizingPath];
    NSError *error = nil;
    NSString *existing = [NSString stringWithContentsOfFile:plistPath encoding:NSUTF8StringEncoding error:&error];
    if (existing && [existing isEqualToString:launchAgent])
        return;

    NSString *launchAgentPath = [@"~/Library/LaunchAgents" stringByStandardizingPath];
    NSFileManager *fm = [NSFileManager defaultManager];
    BOOL isDir = NO;
    if (![fm fileExistsAtPath:launchAgentPath isDirectory:&isDir]) {
        [fm createDirectoryAtPath:launchAgentPath withIntermediateDirectories:YES attributes:nil error:&error];
    }

    if ([fm fileExistsAtPath:plistPath])
        [self unloadJitouchLaunchAgent];

    [launchAgent writeToFile:plistPath atomically:YES encoding:NSUTF8StringEncoding error:&error];
    if (error) {
        NSLog(@"Error creating LaunchAgent at %@: %@", plistPath, [error localizedDescription]);
    } else {
        NSLog(@"Updated LaunchAgent at %@", plistPath);
    }
}

#pragma mark - Menu

- (BOOL)validateMenuItem:(NSMenuItem *)item {
    return YES;
}

- (void)rebuildMenuItems {
    if (!theMenu) return;
    [theMenu removeAllItems];

    if (enAll)
        [theMenu addItemWithTitle:[JitouchLocalizations localizedString:@"Turn Jitouch Off"] action:@selector(switchChange:) keyEquivalent:@""];
    else
        [theMenu addItemWithTitle:[JitouchLocalizations localizedString:@"Turn Jitouch On"] action:@selector(switchChange:) keyEquivalent:@""];

    NSMenuItem *langItem = [theMenu addItemWithTitle:[JitouchLocalizations localizedString:@"Language"] action:nil keyEquivalent:@""];
    NSMenu *langSubmenu = [[[NSMenu alloc] initWithTitle:@"Language"] autorelease];
    NSString *currLang = [settings objectForKey:@"Language"];
    if (!currLang || [currLang length] == 0) currLang = @"auto";
    for (NSDictionary *info in [JitouchLocalizations supportedLanguages]) {
        NSString *code = [info objectForKey:@"code"];
        NSString *title = [info objectForKey:@"native"];
        NSMenuItem *subItem = [langSubmenu addItemWithTitle:title action:@selector(changeLanguageFromMenu:) keyEquivalent:@""];
        [subItem setRepresentedObject:code];
        [subItem setTarget:self];
        if ([code isEqualToString:currLang]) {
            [subItem setState:NSControlStateValueOn];
        } else {
            [subItem setState:NSControlStateValueOff];
        }
    }
    [langItem setSubmenu:langSubmenu];

    [theMenu addItem:[NSMenuItem separatorItem]];
    [theMenu addItemWithTitle:[JitouchLocalizations localizedString:@"Open Preferences..."] action:@selector(preferences:) keyEquivalent:@""];
    [theMenu addItem:[NSMenuItem separatorItem]];
    [theMenu addItemWithTitle:[JitouchLocalizations localizedString:@"Quit Jitouch"] action:@selector(quit:) keyEquivalent:@""];
}

- (void)changeLanguageFromMenu:(NSMenuItem *)sender {
    NSString *lang = [sender representedObject];
    if (lang) {
        [Settings setKey:@"Language" with:lang];
        [Settings noteSettingsUpdated];
        [self refreshMenu];
    }
}

- (void)showIcon {
    theMenu = [[[NSMenu alloc] initWithTitle:@"Contextual Menu"] autorelease];

    [self rebuildMenuItems];

    NSStatusBar *bar = [NSStatusBar systemStatusBar];
    theItem = [bar statusItemWithLength:NSSquareStatusItemLength];
    [theItem retain];
    [theItem setMenu:theMenu];
    [self updateIconImage];
}

- (void)hideIcon {
    [[NSStatusBar systemStatusBar] removeStatusItem:theItem];
    [theItem release];
    theItem = nil;
}

- (void)updateIconImage {
    NSImage *img = [NSImage imageNamed:enAll ? @"logosmall" : @"logosmalloff"];
    [img setTemplate:YES];
    if ([theItem respondsToSelector:@selector(button)] && theItem.button) {
        theItem.button.image = img;
    } else {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
        [theItem setImage:img];
#pragma clang diagnostic pop
    }
}

- (void)preferences:(id)sender  {
    NSString *prefAppPath = [[NSBundle mainBundle] pathForResource:@"Jitouch Preferences" ofType:@"app"];
    if (prefAppPath && [[NSFileManager defaultManager] fileExistsAtPath:prefAppPath]) {
        [[NSWorkspace sharedWorkspace] openURL:[NSURL fileURLWithPath:prefAppPath]];
        return;
    }

    NSString *prefPath = [[NSBundle mainBundle] pathForResource:@"Jitouch" ofType:@"prefPane"];
    if (!prefPath)
        prefPath = [@"~/Library/PreferencePanes/Jitouch.prefPane" stringByExpandingTildeInPath];
    if (![[NSFileManager defaultManager] fileExistsAtPath:prefPath]) {
        prefPath = @"/Library/PreferencePanes/Jitouch.prefPane";
    }

    if ([[NSFileManager defaultManager] fileExistsAtPath:prefPath]) {
        [[NSWorkspace sharedWorkspace] openURL:[NSURL fileURLWithPath:prefPath]];
    } else {
        NSAlert *alert = [[NSAlert alloc] init];
        [alert setMessageText:@"Can't find the jitouch preference panel."];
        [alert setInformativeText:@"Please reinstall jitouch."];
        [alert setAlertStyle:NSAlertStyleWarning];
        [NSApp activateIgnoringOtherApps:YES];
        [alert runModal];
        [alert release];
    }
}


- (void)quit:(id)sender {
    [self unloadJitouchLaunchAgent];

    // Quit
    [NSApp terminate: sender];
}

- (void)refreshMenu {
    if (theItem == nil && [[settings objectForKey:@"ShowIcon"] intValue] == 1){
        [self showIcon];
    } else if (theItem != nil && [[settings objectForKey:@"ShowIcon"] intValue] == 0){
        [self hideIcon];
    }
    if (theItem && theMenu) {
        [self rebuildMenuItems];
        [self updateIconImage];
    }
}

- (void)switchChange:(id)sender {
    enAll = !enAll;
    [self refreshMenu];
    [self saveSettings];

    if (!enAll)
        turnOffGestures();
}

#pragma mark - Settings

- (void)saveSettings {
    [Settings setKey:@"enAll" withInt:enAll];
    [Settings noteSettingsUpdated2];
}

- (void)settingsUpdated:(NSNotification *)aNotification {
    //[Settings loadSettings];

    [Settings loadSettings2:aNotification.userInfo]; // fixes bug in mountain lion
    [self refreshMenu];

    if (!enAll)
        turnOffGestures();
}

#pragma mark - Initialization


- (void)checkAXAPI {
    AXIsProcessTrustedWithOptions((CFDictionaryRef)@{(id)kAXTrustedCheckOptionPrompt: @(YES)});
}

/*
void languageChanged(CFNotificationCenterRef center, void *observer, CFStringRef name, const void *object, CFDictionaryRef userInfo) {
    for (int i = 0; i < 128; i++)
        keyMap[i] = (CGKeyCode)i;
    NSString *inputSource = (NSString*)TISGetInputSourceProperty(TISCopyCurrentKeyboardInputSource(), kTISPropertyLocalizedName);
    if ([inputSource isEqualToString:@"Dvorak"] || [inputSource isEqualToString:@"Svorak"]) {
        keyMap[13] = 43; //w -> ,
        keyMap[12] = 7;  //q -> x
        keyMap[17] = 40; //t -> k
        keyMap[4] = 38;  //h -> j
        keyMap[15] = 31; //r -> o
        keyMap[45] = 37; //n -> l
        keyMap[8] = 34; //c -> i
        keyMap[9] = 47; //v -> >
        keyMap[31] = 1; //o ->
        keyMap[37] = 45; //l -> n
        keyMap[3] = 32; // f -> u
        keyMap[40] = 17;
    } else if ([inputSource isEqualToString:@"French"]) {
        keyMap[13] = 6;  //w -> z
        keyMap[12] = 0;  //q -> a
    }
}
*/

- (void)applicationDidFinishLaunching:(NSNotification *)aNotification {
    NSArray *apps = [NSRunningApplication runningApplicationsWithBundleIdentifier:[[NSBundle mainBundle] bundleIdentifier]];
    for (NSRunningApplication *app in apps) {
        if (app.processIdentifier != [[NSProcessInfo processInfo] processIdentifier]) {
            if (![[[NSProcessInfo processInfo] arguments] containsObject:@"--background"]) {
                [self preferences:nil];
            }
            [NSApp terminate:nil];
            return;
        }
    }

    [Settings loadSettings];
    [self ensureJitouchLaunchAgent];

    [self refreshMenu];

    // Move this task to prefpane instead. Starting at Sierra
    //[self addJitouchToLoginItems];

    cursorWindow = [[CursorWindow alloc] init];

    //languageChanged(NULL, NULL, NULL, NULL, NULL);

    gesture = [[Gesture alloc] init];

    //[self showIcon];

    [self checkAXAPI];

    [[NSDistributedNotificationCenter defaultCenter] addObserver: self
                                                        selector: @selector(settingsUpdated:)
                                                            name: @"My Notification"
                                                          object: @"com.jitouch.Jitouch.PrefpaneTarget"];

    NSNotificationCenter *wsCenter = [[NSWorkspace sharedWorkspace] notificationCenter];
    [wsCenter addObserver:self selector:@selector(systemWillSleep:) name:NSWorkspaceWillSleepNotification object:nil];
    [wsCenter addObserver:self selector:@selector(systemDidWake:) name:NSWorkspaceDidWakeNotification object:nil];
    [wsCenter addObserver:self selector:@selector(screensDidSleep:) name:NSWorkspaceScreensDidSleepNotification object:nil];
    [wsCenter addObserver:self selector:@selector(screensDidWake:) name:NSWorkspaceScreensDidWakeNotification object:nil];
    [wsCenter addObserver:self selector:@selector(sessionDidBecomeActive:) name:NSWorkspaceSessionDidBecomeActiveNotification object:nil];

    // If launched manually (e.g. user clicked Jitouch.app) rather than silently via LaunchAgent (--background)
    if (![[[NSProcessInfo processInfo] arguments] containsObject:@"--background"]) {
        [self preferences:nil];
    }
}

- (BOOL)applicationShouldHandleReopen:(NSApplication *)sender hasVisibleWindows:(BOOL)flag {
    [self preferences:nil];
    return YES;
}

- (void)systemWillSleep:(NSNotification *)aNotification {
    NSLog(@"System will sleep. Putting Jitouch gestures to sleep cleanly.");
    [gesture systemWillSleep];
}

- (void)systemDidWake:(NSNotification *)aNotification {
    NSLog(@"System did wake. Resuming Jitouch gesture engine with resilient multi-stage recovery.");
    [gesture systemDidWake];
}

- (void)screensDidSleep:(NSNotification *)aNotification {
    NSLog(@"Screens did sleep. Putting Jitouch gestures to sleep cleanly.");
    [gesture systemWillSleep];
}

- (void)screensDidWake:(NSNotification *)aNotification {
    NSLog(@"Screens did wake. Verifying event tap and input devices.");
    [gesture systemDidWake];
}

- (void)sessionDidBecomeActive:(NSNotification *)aNotification {
    NSLog(@"User session became active (unlocked). Ensuring Jitouch engine active.");
    [gesture systemDidWake];
}

- (void)wokeUp:(NSNotification *)aNotification {
    [self systemDidWake:aNotification];
}

- (void)reload {
    [gesture systemDidWake];
}

#pragma mark -

- (void) dealloc {
    [cursorWindow release];
    [super dealloc];
}

@end
