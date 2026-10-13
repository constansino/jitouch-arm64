//
//  JitouchPref.h
//  Jitouch
//
//  Copyright 2021 Supasorn Suwajanakorn and Sukolsak Sakshuwong. All rights reserved.
//

#import <PreferencePanes/PreferencePanes.h>

@class KeyTextView;
@class Update;

@interface JitouchPref : NSPreferencePane {
    NSWindow *window;

    IBOutlet NSSlider *sdClickSpeed;
    IBOutlet NSSlider *sdSensitivity;
    IBOutlet NSSegmentedControl *scAll;
    IBOutlet NSButton *cbShowIcon;
    IBOutlet NSTabView *mainTabView;
    IBOutlet NSScrollView *scrollView;
    IBOutlet NSPopUpButton *loggingMode;

    KeyTextView *keyTextView;
    NSPopUpButton *languagePopUp;
    NSTextField *languageLabel;

    NSTabViewItem *settingsTabItem;
    NSView *settingsView;
    NSBox *settingsLangBox;
    NSTextField *settingsLangLbl;
    NSPopUpButton *settingsLangPopUp;
    NSTextField *settingsLangDesc;
    NSBox *settingsGeneralBox;
    NSButton *settingsCbIcon;
    NSTextField *settingsGestureLbl;
    NSSegmentedControl *settingsSc;
    NSBox *settingsSysBox;
    NSTextField *settingsLogLbl;
    NSPopUpButton *settingsLogPop;
    NSTextField *settingsA11yLbl;
    NSTextField *settingsVerLbl;
}

- (IBAction)change:(id)sender;
- (IBAction)changeLanguage:(id)sender;
- (IBAction)settingsCbIconChanged:(id)sender;
- (IBAction)settingsScChanged:(id)sender;
- (IBAction)settingsLogChanged:(id)sender;
- (void)updateLocalization;
- (void)mainViewDidLoad;

@end
