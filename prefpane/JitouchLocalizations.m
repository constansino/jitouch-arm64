//
//  JitouchLocalizations.m
//  Jitouch
//
//  Copyright 2026 Jitouch. All rights reserved.
//

#import "JitouchLocalizations.h"
#import "Settings.h"

@implementation JitouchLocalizations

static NSDictionary<NSString *, NSDictionary *> *uiDictByLang = nil;
static NSDictionary<NSString *, NSDictionary *> *gestureDictByLang = nil;
static NSDictionary<NSString *, NSDictionary *> *actionDictByLang = nil;

static NSDictionary<NSString *, NSString *> *reverseUIMap = nil;
static NSDictionary<NSString *, NSString *> *reverseGestureMap = nil;
static NSDictionary<NSString *, NSString *> *reverseActionMap = nil;

+ (void)initialize {
    if (self == [JitouchLocalizations class]) {
        // MARK: - UI Translations
        NSDictionary *uiZhHans = @{
            @"On": @"开启",
            @"Off": @"关闭",
            @"Show Icon in Menu Bar": @"在菜单栏显示图标",
            @"Tap Speed": @"轻点速度",
            @"Slow": @"慢",
            @"Fast": @"快",
            @"Sensitivity": @"灵敏度",
            @"Soft": @"轻",
            @"Hard": @"重",
            @"Language:": @"语言:",
            @"Language": @"语言",
            @"Follow System": @"跟随系统",
            @"English": @"English",
            @"简体中文": @"简体中文",
            @"繁體中文": @"繁體中文",
            @"日本語": @"日本語",
            @"한국어": @"한국어",
            @"Deutsch": @"Deutsch",
            @"Français": @"Français",
            @"Español": @"Español",
            @"Trackpad": @"触控板",
            @"Magic Mouse": @"妙控鼠标",
            @"Characters": @"字符手势",
            @"About": @"关于",
            @"Enable Trackpad gestures": @"启用触控板手势",
            @"Enable Magic Mouse gestures": @"启用妙控鼠标手势",
            @"Right-handed": @"右手操作",
            @"Left-handed": @"左手操作",
            @"Gestures": @"手势",
            @"Action": @"操作",
            @"Enable": @"启用",
            @"Add": @"添加",
            @"Remove": @"删除",
            @"Restore Defaults": @"恢复默认",
            @"Save": @"保存",
            @"Cancel": @"取消",
            @"All Applications": @"所有应用程序",
            @"Other...": @"选择其他应用...",
            @"Gesture Settings": @"手势设置",
            @"Application:": @"应用程序:",
            @"Gesture:": @"手势:",
            @"Action:": @"操作:",
            @"Shortcut:": @"快捷键:",
            @"or": @"或",
            @"Or press a shortcut:": @"或按下键盘快捷键:",
            @"Enable on Trackpad": @"在触控板上启用字符绘制识别",
            @"Enable on Magic Mouse": @"在妙控鼠标上启用字符绘制识别",
            @"Advanced Settings...": @"高级设置...",
            @"Advanced": @"高级设置",
            @"Mouse button to activate:": @"用于激活绘制的鼠标按键:",
            @"Left": @"左键",
            @"Right": @"右键",
            @"Middle": @"中键",
            @"Drawing mode:": @"绘制模式:",
            @"One-finger drawing": @"单指绘制 (一指固定，另一指绘制)",
            @"Two-finger drawing": @"双指绘制 (双指并拢移动绘制)",
            @"Done": @"完成",
            @"Logging Mode": @"日志模式",
            @"Default": @"默认",
            @"Quiet": @"安静 (无日志)",
            @"Info": @"常规信息",
            @"Debug": @"详细调试",
            @"Turn Jitouch Off": @"关闭 Jitouch",
            @"Turn Jitouch On": @"开启 Jitouch",
            @"Open Preferences...": @"打开偏好设置...",
            @"Quit Jitouch": @"退出 Jitouch",
            @"Determine how fast you need to tap fingers to perform actions": @"设置触发手势所需的双击/轻点速度间隔",
            @"Higher sensitivity means you need to tap the trackpad harder": @"较高的灵敏度需要更用力/更大面积接触触控板",
            @"Settings": @"设置",
            @"Interface Language": @"界面语言",
            @"Select interface language, changes take effect immediately": @"选择偏好设置与状态栏界面的显示语言，即时生效。",
            @"General Options": @"常规选项",
            @"Start Jitouch at login": @"开机自动启动 Jitouch",
            @"Global Gesture Recognition:": @"手势识别总开关:",
            @"Diagnostics & System": @"系统与诊断",
            @"Logging Mode:": @"日志模式:",
            @"Accessibility Status:": @"辅助功能权限:",
            @"Authorized": @"已授权 ✓",
            @"Not Authorized": @"未授权 ⚠️ (请在系统设置中允许)",
            @"Version 3.0": @"Jitouch 3.0 (原生 Universal / Apple Silicon 优化)",
            @"Select a script to run when gesture is triggered:": @"选择手势触发时执行的脚本:",
            @"Choose Script": @"选择脚本",
            @"Can't find the script \"%@\"": @"无法找到脚本 “%@”",
            @"Can't open the file \"%@\"": @"无法打开文件 “%@”"
        };

        NSDictionary *uiZhHant = @{
            @"On": @"開啟",
            @"Off": @"關閉",
            @"Show Icon in Menu Bar": @"在選單列顯示圖示",
            @"Tap Speed": @"輕點速度",
            @"Slow": @"慢",
            @"Fast": @"快",
            @"Sensitivity": @"靈敏度",
            @"Soft": @"輕",
            @"Hard": @"重",
            @"Language:": @"語言:",
            @"Language": @"語言",
            @"Follow System": @"跟隨系統",
            @"Trackpad": @"觸控板",
            @"Magic Mouse": @"巧控滑鼠",
            @"Characters": @"字符手勢",
            @"About": @"關於",
            @"Enable Trackpad gestures": @"啟用觸控板手勢",
            @"Enable Magic Mouse gestures": @"啟用巧控滑鼠手勢",
            @"Right-handed": @"右手操作",
            @"Left-handed": @"左手操作",
            @"Gestures": @"手勢",
            @"Action": @"操作",
            @"Enable": @"啟用",
            @"Add": @"新增",
            @"Remove": @"刪除",
            @"Restore Defaults": @"回復預設值",
            @"Save": @"儲存",
            @"Cancel": @"取消",
            @"All Applications": @"所有應用程式",
            @"Other...": @"選擇其他應用程式...",
            @"Gesture Settings": @"手勢設定",
            @"Application:": @"應用程式:",
            @"Gesture:": @"手勢:",
            @"Action:": @"操作:",
            @"Shortcut:": @"快速鍵:",
            @"or": @"或",
            @"Or press a shortcut:": @"或按下鍵盤快速鍵:",
            @"Enable on Trackpad": @"在觸控板上啟用字符識別",
            @"Enable on Magic Mouse": @"在巧控滑鼠上啟用字符識別",
            @"Advanced Settings...": @"進階設定...",
            @"Advanced": @"進階設定",
            @"Mouse button to activate:": @"用於啟動繪製的滑鼠按鍵:",
            @"Left": @"左鍵",
            @"Right": @"右鍵",
            @"Middle": @"中鍵",
            @"Drawing mode:": @"繪製模式:",
            @"One-finger drawing": @"單指繪製 (一指固定，另一指繪製)",
            @"Two-finger drawing": @"雙指繪製 (雙指並攏移動繪製)",
            @"Done": @"完成",
            @"Logging Mode": @"記錄模式",
            @"Default": @"預設",
            @"Quiet": @"安靜 (無記錄)",
            @"Info": @"一般資訊",
            @"Debug": @"詳細偵錯",
            @"Turn Jitouch Off": @"關閉 Jitouch",
            @"Turn Jitouch On": @"開啟 Jitouch",
            @"Open Preferences...": @"打開偏好設定...",
            @"Quit Jitouch": @"結束 Jitouch",
            @"Determine how fast you need to tap fingers to perform actions": @"設定觸發手勢所需的輕點速度間隔",
            @"Higher sensitivity means you need to tap the trackpad harder": @"較高的靈敏度需要更用力/更大接觸面積",
            @"Settings": @"設定",
            @"Interface Language": @"介面語言",
            @"Select interface language, changes take effect immediately": @"選擇偏好設定與狀態列介面的顯示語言，即時生效。",
            @"General Options": @"一般選項",
            @"Start Jitouch at login": @"開機自動啟動 Jitouch",
            @"Global Gesture Recognition:": @"手勢辨識總開關:",
            @"Diagnostics & System": @"系統與診斷",
            @"Logging Mode:": @"日誌輸出層級:",
            @"Accessibility Status:": @"輔助功能權限:",
            @"Authorized": @"已授權 ✓",
            @"Not Authorized": @"未授權 ⚠️ (請在系統設定中允許)",
            @"Version 3.0": @"Jitouch 3.0 (原生 Universal / Apple Silicon 優化)",
            @"Select a script to run when gesture is triggered:": @"選擇手勢觸發時執行的指令碼:",
            @"Choose Script": @"選擇指令碼",
            @"Can't find the script \"%@\"": @"無法找到指令碼「%@」",
            @"Can't open the file \"%@\"": @"無法開啟檔案「%@」"
        };

        NSDictionary *uiJa = @{
            @"On": @"オン",
            @"Off": @"オフ",
            @"Show Icon in Menu Bar": @"メニューバーにアイコンを表示",
            @"Tap Speed": @"タップ速度",
            @"Slow": @"遅い",
            @"Fast": @"速い",
            @"Sensitivity": @"感度",
            @"Soft": @"弱",
            @"Hard": @"強",
            @"Language:": @"言語:",
            @"Language": @"言語",
            @"Follow System": @"システムに従う",
            @"Trackpad": @"トラックパッド",
            @"Magic Mouse": @"Magic Mouse",
            @"Characters": @"文字ジェスチャー",
            @"About": @"情報",
            @"Enable Trackpad gestures": @"トラックパッドのジェスチャーを有効化",
            @"Enable Magic Mouse gestures": @"Magic Mouseのジェスチャーを有効化",
            @"Right-handed": @"右手用",
            @"Left-handed": @"左手用",
            @"Gestures": @"ジェスチャー",
            @"Action": @"アクション",
            @"Enable": @"有効",
            @"Add": @"追加",
            @"Remove": @"削除",
            @"Restore Defaults": @"デフォルトに戻す",
            @"Save": @"保存",
            @"Cancel": @"キャンセル",
            @"All Applications": @"すべてのアプリケーション",
            @"Other...": @"その他...",
            @"Gesture Settings": @"ジェスチャー設定",
            @"Application:": @"アプリケーション:",
            @"Gesture:": @"ジェスチャー:",
            @"Action:": @"アクション:",
            @"Shortcut:": @"ショートカット:",
            @"or": @"または",
            @"Or press a shortcut:": @"ショートカットを入力:",
            @"Enable on Trackpad": @"トラックパッドで文字認識を有効化",
            @"Enable on Magic Mouse": @"Magic Mouseで文字認識を有効化",
            @"Advanced Settings...": @"詳細設定...",
            @"Advanced": @"詳細設定",
            @"Mouse button to activate:": @"認識を開始するボタン:",
            @"Left": @"左クリック",
            @"Right": @"右クリック",
            @"Middle": @"中クリック",
            @"Drawing mode:": @"描画モード:",
            @"One-finger drawing": @"1本指描画 (1本固定、もう1本で描く)",
            @"Two-finger drawing": @"2本指描画 (2本指を揃えて描く)",
            @"Done": @"完了",
            @"Logging Mode": @"ログモード",
            @"Default": @"デフォルト",
            @"Quiet": @"無音 (ログなし)",
            @"Info": @"情報",
            @"Debug": @"デバッグ",
            @"Turn Jitouch Off": @"Jitouch を停止",
            @"Turn Jitouch On": @"Jitouch を起動",
            @"Open Preferences...": @"設定を開く...",
            @"Quit Jitouch": @"Jitouch を終了",
            @"Determine how fast you need to tap fingers to perform actions": @"ジェスチャー実行のタップ間隔を調整します",
            @"Higher sensitivity means you need to tap the trackpad harder": @"感度を上げるとよりしっかり触れる必要があります",
            @"Settings": @"設定",
            @"Interface Language": @"インターフェース言語",
            @"Select interface language, changes take effect immediately": @"Jitouch の表示言語を選択します。変更は即座に反映されます。",
            @"General Options": @"一般オプション",
            @"Start Jitouch at login": @"ログイン時に Jitouch を起動",
            @"Global Gesture Recognition:": @"ジェスチャー認識マスター:",
            @"Diagnostics & System": @"システムと診断",
            @"Logging Mode:": @"ログ出力レベル:",
            @"Accessibility Status:": @"アクセシビリティ権限:",
            @"Authorized": @"許可済み ✓",
            @"Not Authorized": @"未許可 ⚠️ (システム設定で許可してください)",
            @"Version 3.0": @"Jitouch 3.0 (ネイティブ Universal / Apple Silicon 最適化)",
            @"Select a script to run when gesture is triggered:": @"ジェスチャー実行時に呼び出すスクリプトを選択:",
            @"Choose Script": @"スクリプトを選択",
            @"Can't find the script \"%@\"": @"スクリプト「%@」が見つかりません",
            @"Can't open the file \"%@\"": @"ファイル「%@」を開けません"
        };

        NSDictionary *uiKo = @{
            @"On": @"켬",
            @"Off": @"끔",
            @"Show Icon in Menu Bar": @"메뉴 막대에 아이콘 표시",
            @"Tap Speed": @"탭 속도",
            @"Slow": @"느리게",
            @"Fast": @"빠르게",
            @"Sensitivity": @"민감도",
            @"Soft": @"부드럽게",
            @"Hard": @"강하게",
            @"Language:": @"언어:",
            @"Language": @"언어",
            @"Follow System": @"시스템 설정 따름",
            @"Trackpad": @"트랙패드",
            @"Magic Mouse": @"Magic Mouse",
            @"Characters": @"문자 제스처",
            @"About": @"정보",
            @"Enable Trackpad gestures": @"트랙패드 제스처 활성화",
            @"Enable Magic Mouse gestures": @"Magic Mouse 제스처 활성화",
            @"Right-handed": @"오른손잡이",
            @"Left-handed": @"왼손잡이",
            @"Gestures": @"제스처",
            @"Action": @"동작",
            @"Enable": @"활성화",
            @"Add": @"추가",
            @"Remove": @"제거",
            @"Restore Defaults": @"기본값 복원",
            @"Save": @"저장",
            @"Cancel": @"취소",
            @"All Applications": @"모든 응용 프로그램",
            @"Other...": @"기타...",
            @"Gesture Settings": @"제스처 설정",
            @"Application:": @"응용 프로그램:",
            @"Gesture:": @"제스처:",
            @"Action:": @"동작:",
            @"Shortcut:": @"단축키:",
            @"or": @"또는",
            @"Or press a shortcut:": @"또는 단축키를 누르세요:",
            @"Enable on Trackpad": @"트랙패드에서 문자 인식 사용",
            @"Enable on Magic Mouse": @"Magic Mouse에서 문자 인식 사용",
            @"Advanced Settings...": @"고급 설정...",
            @"Advanced": @"고급 설정",
            @"Mouse button to activate:": @"그리기를 활성화할 마우스 버튼:",
            @"Left": @"왼쪽",
            @"Right": @"오른쪽",
            @"Middle": @"가운데",
            @"Drawing mode:": @"그리기 모드:",
            @"One-finger drawing": @"한 손가락 그리기 (한 손가락 고정 후 다른 손가락으로 그리기)",
            @"Two-finger drawing": @"두 손가락 그리기 (두 손가락을 모아 그리기)",
            @"Done": @"완료",
            @"Logging Mode": @"로그 모드",
            @"Default": @"기본값",
            @"Quiet": @"조용히 (로그 없음)",
            @"Info": @"정보",
            @"Debug": @"디버그",
            @"Turn Jitouch Off": @"Jitouch 끄기",
            @"Turn Jitouch On": @"Jitouch 켜기",
            @"Open Preferences...": @"환경설정 열기...",
            @"Quit Jitouch": @"Jitouch 종료",
            @"Determine how fast you need to tap fingers to perform actions": @"제스처 인식에 필요한 손가락 탭 간격을 설정합니다",
            @"Higher sensitivity means you need to tap the trackpad harder": @"민감도를 높이면 트랙패드를 더 확실하게 접촉해야 합니다",
            @"Settings": @"설정",
            @"Interface Language": @"인터페이스 언어",
            @"Select interface language, changes take effect immediately": @"Jitouch의 표시 언어를 선택합니다. 변경 사항은 즉시 적용됩니다.",
            @"General Options": @"일반 옵션",
            @"Start Jitouch at login": @"로그인 시 Jitouch 자동 실행",
            @"Global Gesture Recognition:": @"제스처 인식 마스터 스위치:",
            @"Diagnostics & System": @"시스템 및 진단",
            @"Logging Mode:": @"로그 수준:",
            @"Accessibility Status:": @"손쉬운 사용 권한:",
            @"Authorized": @"허용됨 ✓",
            @"Not Authorized": @"허용되지 않음 ⚠️ (시스템 설정에서 활성화 필요)",
            @"Version 3.0": @"Jitouch 3.0 (Universal / Apple Silicon 최적화)",
            @"Select a script to run when gesture is triggered:": @"제스처 트리거 시 실행할 스크립트 선택:",
            @"Choose Script": @"스크립트 선택",
            @"Can't find the script \"%@\"": @"스크립트 \"%@\"을(를) 찾을 수 없습니다",
            @"Can't open the file \"%@\"": @"파일 \"%@\"을(를) 열 수 없습니다"
        };

        NSDictionary *uiDe = @{
            @"On": @"Ein",
            @"Off": @"Aus",
            @"Show Icon in Menu Bar": @"Symbol in Menüleiste anzeigen",
            @"Tap Speed": @"Tippgeschwindigkeit",
            @"Slow": @"Langsam",
            @"Fast": @"Schnell",
            @"Sensitivity": @"Empfindlichkeit",
            @"Soft": @"Leicht",
            @"Hard": @"Fest",
            @"Language:": @"Sprache:",
            @"Language": @"Sprache",
            @"Follow System": @"Systemstandard",
            @"Trackpad": @"Trackpad",
            @"Magic Mouse": @"Magic Mouse",
            @"Characters": @"Zeichengesten",
            @"About": @"Über",
            @"Enable Trackpad gestures": @"Trackpad-Gesten aktivieren",
            @"Enable Magic Mouse gestures": @"Magic Mouse-Gesten aktivieren",
            @"Right-handed": @"Rechtshänder",
            @"Left-handed": @"Linkshänder",
            @"Gestures": @"Gesten",
            @"Action": @"Aktion",
            @"Enable": @"Aktivieren",
            @"Add": @"Hinzufügen",
            @"Remove": @"Entfernen",
            @"Restore Defaults": @"Zurücksetzen",
            @"Save": @"Speichern",
            @"Cancel": @"Abbrechen",
            @"All Applications": @"Alle Programme",
            @"Other...": @"Andere...",
            @"Gesture Settings": @"Gesteneinstellungen",
            @"Application:": @"Programm:",
            @"Gesture:": @"Geste:",
            @"Action:": @"Aktion:",
            @"Shortcut:": @"Tastaturkurzbefehl:",
            @"or": @"oder",
            @"Or press a shortcut:": @"Oder Kurzbefehl drücken:",
            @"Enable on Trackpad": @"Zeichenerkennung auf Trackpad",
            @"Enable on Magic Mouse": @"Zeichenerkennung auf Magic Mouse",
            @"Advanced Settings...": @"Erweiterte Einstellungen...",
            @"Advanced": @"Erweitert",
            @"Mouse button to activate:": @"Aktivierungstaste:",
            @"Left": @"Links",
            @"Right": @"Rechts",
            @"Middle": @"Mitte",
            @"Drawing mode:": @"Zeichenmodus:",
            @"One-finger drawing": @"Ein-Finger-Zeichnen (1 fixiert, 1 zeichnet)",
            @"Two-finger drawing": @"Zwei-Finger-Zeichnen",
            @"Done": @"Fertig",
            @"Logging Mode": @"Protokollierungsmodus",
            @"Default": @"Standard",
            @"Quiet": @"Lautlos",
            @"Info": @"Info",
            @"Debug": @"Debug",
            @"Turn Jitouch Off": @"Jitouch ausschalten",
            @"Turn Jitouch On": @"Jitouch einschalten",
            @"Open Preferences...": @"Einstellungen öffnen...",
            @"Quit Jitouch": @"Jitouch beenden",
            @"Determine how fast you need to tap fingers to perform actions": @"Legt fest, wie schnell getippt werden muss",
            @"Higher sensitivity means you need to tap the trackpad harder": @"Höhere Empfindlichkeit erfordert festeres Tippen",
            @"Settings": @"Einstellungen",
            @"Interface Language": @"Benutzeroberflächensprache",
            @"Select interface language, changes take effect immediately": @"Wählen Sie die Benutzeroberflächensprache. Änderungen werden sofort übernommen.",
            @"General Options": @"Allgemeine Optionen",
            @"Start Jitouch at login": @"Jitouch bei der Anmeldung starten",
            @"Global Gesture Recognition:": @"Hauptschalter Gestenerkennung:",
            @"Diagnostics & System": @"System & Diagnose",
            @"Logging Mode:": @"Protokollierungsmodus:",
            @"Accessibility Status:": @"Bedienungshilfen-Status:",
            @"Authorized": @"Autorisiert ✓",
            @"Not Authorized": @"Nicht autorisiert ⚠️ (in Systemeinstellungen aktivieren)",
            @"Version 3.0": @"Jitouch 3.0 (Universal / Apple Silicon optimiert)",
            @"Select a script to run when gesture is triggered:": @"Wählen Sie ein Skript aus, das bei dieser Geste ausgeführt werden soll:",
            @"Choose Script": @"Skript auswählen",
            @"Can't find the script \"%@\"": @"Skript „%@“ konnte nicht gefunden werden",
            @"Can't open the file \"%@\"": @"Datei „%@“ konnte nicht geöffnet werden"
        };

        NSDictionary *uiFr = @{
            @"On": @"Activé",
            @"Off": @"Désactivé",
            @"Show Icon in Menu Bar": @"Afficher dans la barre des menus",
            @"Tap Speed": @"Vitesse de frappe",
            @"Slow": @"Lent",
            @"Fast": @"Rapide",
            @"Sensitivity": @"Sensibilité",
            @"Soft": @"Doux",
            @"Hard": @"Ferme",
            @"Language:": @"Langue :",
            @"Language": @"Langue",
            @"Follow System": @"Système par défaut",
            @"Trackpad": @"Trackpad",
            @"Magic Mouse": @"Magic Mouse",
            @"Characters": @"Gestes de caractères",
            @"About": @"À propos",
            @"Enable Trackpad gestures": @"Activer les gestes du trackpad",
            @"Enable Magic Mouse gestures": @"Activer les gestes Magic Mouse",
            @"Right-handed": @"Droitier",
            @"Left-handed": @"Gaucher",
            @"Gestures": @"Gestes",
            @"Action": @"Action",
            @"Enable": @"Activer",
            @"Add": @"Ajouter",
            @"Remove": @"Supprimer",
            @"Restore Defaults": @"Rétablir par défaut",
            @"Save": @"Enregistrer",
            @"Cancel": @"Annuler",
            @"All Applications": @"Toutes les applications",
            @"Other...": @"Autre...",
            @"Gesture Settings": @"Paramètres du geste",
            @"Application:": @"Application :",
            @"Gesture:": @"Geste :",
            @"Action:": @"Action :",
            @"Shortcut:": @"Raccourci :",
            @"or": @"ou",
            @"Or press a shortcut:": @"Ou appuyez sur un raccourci :",
            @"Enable on Trackpad": @"Reconnaissance sur trackpad",
            @"Enable on Magic Mouse": @"Reconnaissance sur Magic Mouse",
            @"Advanced Settings...": @"Paramètres avancés...",
            @"Advanced": @"Avancé",
            @"Mouse button to activate:": @"Bouton d'activation :",
            @"Left": @"Gauche",
            @"Right": @"Droit",
            @"Middle": @"Milieu",
            @"Drawing mode:": @"Mode de tracé :",
            @"One-finger drawing": @"Tracé à 1 doigt (1 fixe, 1 trace)",
            @"Two-finger drawing": @"Tracé à 2 doigts",
            @"Done": @"Terminé",
            @"Logging Mode": @"Mode journal",
            @"Default": @"Par défaut",
            @"Quiet": @"Silencieux",
            @"Info": @"Info",
            @"Debug": @"Débogage",
            @"Turn Jitouch Off": @"Désactiver Jitouch",
            @"Turn Jitouch On": @"Activer Jitouch",
            @"Open Preferences...": @"Ouvrir les préférences...",
            @"Quit Jitouch": @"Quitter Jitouch",
            @"Determine how fast you need to tap fingers to perform actions": @"Détermine l'intervalle requis pour taper les doigts",
            @"Higher sensitivity means you need to tap the trackpad harder": @"Une sensibilité plus élevée requiert un appui plus net",
            @"Settings": @"Réglages",
            @"Interface Language": @"Langue de l'interface",
            @"Select interface language, changes take effect immediately": @"Choisissez la langue de l'interface. Les modifications s'appliquent immédiatement.",
            @"General Options": @"Options générales",
            @"Start Jitouch at login": @"Lancer Jitouch à la connexion",
            @"Global Gesture Recognition:": @"Reconnaissance des gestes :",
            @"Diagnostics & System": @"Système et diagnostics",
            @"Logging Mode:": @"Niveau de journalisation :",
            @"Accessibility Status:": @"Statut d'accessibilité :",
            @"Authorized": @"Autorisé ✓",
            @"Not Authorized": @"Non autorisé ⚠️ (activer dans Réglages Système)",
            @"Version 3.0": @"Jitouch 3.0 (Universal / Optimisé Apple Silicon)",
            @"Select a script to run when gesture is triggered:": @"Sélectionnez un script à exécuter lors du déclenchement du geste :",
            @"Choose Script": @"Choisir un script",
            @"Can't find the script \"%@\"": @"Impossible de trouver le script «%@»",
            @"Can't open the file \"%@\"": @"Impossible d'ouvrir le fichier «%@»"
        };

        NSDictionary *uiEs = @{
            @"On": @"Activado",
            @"Off": @"Desactivado",
            @"Show Icon in Menu Bar": @"Mostrar icono en la barra de menús",
            @"Tap Speed": @"Velocidad de toque",
            @"Slow": @"Lento",
            @"Fast": @"Rápido",
            @"Sensitivity": @"Sensibilidad",
            @"Soft": @"Suave",
            @"Hard": @"Firme",
            @"Language:": @"Idioma:",
            @"Language": @"Idioma",
            @"Follow System": @"Seguir el sistema",
            @"Trackpad": @"Trackpad",
            @"Magic Mouse": @"Magic Mouse",
            @"Characters": @"Gestos de caracteres",
            @"About": @"Acerca de",
            @"Enable Trackpad gestures": @"Activar gestos del trackpad",
            @"Enable Magic Mouse gestures": @"Activar gestos de Magic Mouse",
            @"Right-handed": @"Diestro",
            @"Left-handed": @"Zurdo",
            @"Gestures": @"Gestos",
            @"Action": @"Acción",
            @"Enable": @"Activar",
            @"Add": @"Añadir",
            @"Remove": @"Eliminar",
            @"Restore Defaults": @"Restablecer valores",
            @"Save": @"Guardar",
            @"Cancel": @"Cancelar",
            @"All Applications": @"Todas las aplicaciones",
            @"Other...": @"Otra...",
            @"Gesture Settings": @"Ajustes de gesto",
            @"Application:": @"Aplicación:",
            @"Gesture:": @"Gesto:",
            @"Action:": @"Acción:",
            @"Shortcut:": @"Atajo:",
            @"or": @"o",
            @"Or press a shortcut:": @"O pulsa un atajo:",
            @"Enable on Trackpad": @"Reconocimiento en trackpad",
            @"Enable on Magic Mouse": @"Reconocimiento en Magic Mouse",
            @"Advanced Settings...": @"Ajustes avanzados...",
            @"Advanced": @"Avanzado",
            @"Mouse button to activate:": @"Botón para activar:",
            @"Left": @"Izquierdo",
            @"Right": @"Derecho",
            @"Middle": @"Central",
            @"Drawing mode:": @"Modo de dibujo:",
            @"One-finger drawing": @"Dibujo con 1 dedo (1 fijo, 1 dibuja)",
            @"Two-finger drawing": @"Dibujo con 2 dedos",
            @"Done": @"Aceptar",
            @"Logging Mode": @"Modo de registro",
            @"Default": @"Por omisión",
            @"Quiet": @"Silencioso",
            @"Info": @"Información",
            @"Debug": @"Depuración",
            @"Turn Jitouch Off": @"Desactivar Jitouch",
            @"Turn Jitouch On": @"Activar Jitouch",
            @"Open Preferences...": @"Abrir preferencias...",
            @"Quit Jitouch": @"Salir de Jitouch",
            @"Determine how fast you need to tap fingers to perform actions": @"Determina la rapidez con la que tocar para accionar",
            @"Higher sensitivity means you need to tap the trackpad harder": @"Mayor sensibilidad requiere mayor presión",
            @"Settings": @"Ajustes",
            @"Interface Language": @"Idioma de la interfaz",
            @"Select interface language, changes take effect immediately": @"Elija el idioma de la interfaz. Los cambios se aplican de inmediato.",
            @"General Options": @"Opciones generales",
            @"Start Jitouch at login": @"Iniciar Jitouch al iniciar sesión",
            @"Global Gesture Recognition:": @"Interruptor general de gestos:",
            @"Diagnostics & System": @"Sistema y diagnóstico",
            @"Logging Mode:": @"Nivel de registro:",
            @"Accessibility Status:": @"Estado de accesibilidad:",
            @"Authorized": @"Autorizado ✓",
            @"Not Authorized": @"No autorizado ⚠️ (activar en Ajustes del Sistema)",
            @"Version 3.0": @"Jitouch 3.0 (Universal / Optimizado para Apple Silicon)",
            @"Select a script to run when gesture is triggered:": @"Seleccione un script para ejecutar cuando se active el gesto:",
            @"Choose Script": @"Elegir script",
            @"Can't find the script \"%@\"": @"No se puede encontrar el script «%@»",
            @"Can't open the file \"%@\"": @"No se puede abrir el archivo «%@»"
        };

        uiDictByLang = [@{
            @"zh-Hans": uiZhHans,
            @"zh-Hant": uiZhHant,
            @"ja": uiJa,
            @"ko": uiKo,
            @"de": uiDe,
            @"fr": uiFr,
            @"es": uiEs
        } copy];

        // MARK: - Gesture Translations
        NSDictionary *gestureZhHans = @{
            @"One-Fix Left-Tap": @"固定单指·左轻点",
            @"One-Fix Right-Tap": @"固定单指·右轻点",
            @"One-Fix One-Slide": @"固定单指·单指滑动",
            @"One-Fix Two-Slide-Up": @"固定单指·双指上滑",
            @"One-Fix Two-Slide-Down": @"固定单指·双指下滑",
            @"One-Fix-Press Two-Slide-Up": @"按下单指·双指上滑",
            @"One-Fix-Press Two-Slide-Down": @"按下单指·双指下滑",
            @"Two-Fix Index-Double-Tap": @"固定双指·食指双击",
            @"Two-Fix Middle-Double-Tap": @"固定双指·中指双击",
            @"Two-Fix Ring-Double-Tap": @"固定双指·无名指双击",
            @"Two-Fix One-Slide-Up": @"固定双指·单指上滑",
            @"Two-Fix One-Slide-Down": @"固定双指·单指下滑",
            @"Two-Fix One-Slide-Left": @"固定双指·单指左滑",
            @"Two-Fix One-Slide-Right": @"固定双指·单指右滑",
            @"Three-Finger Tap": @"三指轻点",
            @"Three-Finger Click": @"三指点按",
            @"Three-Finger Pinch-In": @"三指捏合",
            @"Three-Finger Pinch-Out": @"三指张开",
            @"Three-Swipe-Up": @"三指上轻扫",
            @"Three-Swipe-Down": @"三指下轻扫",
            @"Three-Swipe-Left": @"三指左轻扫",
            @"Three-Swipe-Right": @"三指右轻扫",
            @"Four-Finger Tap": @"四指轻点",
            @"Four-Finger Click": @"四指点按",
            @"Four-Swipe-Up": @"四指上轻扫",
            @"Four-Swipe-Down": @"四指下轻扫",
            @"Four-Swipe-Left": @"四指左轻扫",
            @"Four-Swipe-Right": @"四指右轻扫",
            @"Pinky-To-Index": @"小指划向食指",
            @"Index-To-Pinky": @"食指划向小指",
            @"Left-Side Scroll": @"左侧边缘滚动",
            @"Right-Side Scroll": @"右侧边缘滚动",
            @"All Unassigned Gestures": @"所有未分配手势",
            @"Middle-Fix Index-Near-Tap": @"固定中指·食指近端轻点",
            @"Middle-Fix Index-Far-Tap": @"固定中指·食指远端轻点",
            @"Index-Fix Middle-Near-Tap": @"固定食指·中指近端轻点",
            @"Index-Fix Middle-Far-Tap": @"固定食指·中指远端轻点",
            @"Middle-Fix Index-Slide-Out": @"固定中指·食指外滑",
            @"Middle-Fix Index-Slide-In": @"固定中指·食指内滑",
            @"Index-Fix Middle-Slide-Out": @"固定食指·中指外滑",
            @"Index-Fix Middle-Slide-In": @"固定食指·中指内滑",
            @"V-Shape": @"V形手势",
            @"Middle Click": @"鼠标中键点击",
            @"Thumb": @"大拇指手势",
            @"Up": @"向上划",
            @"Down": @"向下划",
            @"Left": @"向左划",
            @"Right": @"向右划",
            @"Left-Right": @"先左后右划",
            @"Right-Left": @"先右后左划",
            @"Up-Left": @"先上后左划",
            @"Up-Right": @"先上后右划",
            @"Left-Up": @"先左后上划",
            @"Right-Up": @"先右后上划",
            @"/ Up": @"右上斜划 (/) 上",
            @"/ Down": @"右上斜划 (/) 下",
            @"\\ Up": @"左上斜划 (\\) 上",
            @"\\ Down": @"左上斜划 (\\) 下"
        };

        NSDictionary *gestureZhHant = @{
            @"One-Fix Left-Tap": @"固定單指·左輕點",
            @"One-Fix Right-Tap": @"固定單指·右輕點",
            @"One-Fix One-Slide": @"固定單指·單指滑動",
            @"One-Fix Two-Slide-Up": @"固定單指·雙指上滑",
            @"One-Fix Two-Slide-Down": @"固定單指·雙指下滑",
            @"One-Fix-Press Two-Slide-Up": @"按下單指·雙指上滑",
            @"One-Fix-Press Two-Slide-Down": @"按下單指·雙指下滑",
            @"Two-Fix Index-Double-Tap": @"固定雙指·食指雙擊",
            @"Two-Fix Middle-Double-Tap": @"固定雙指·中指雙擊",
            @"Two-Fix Ring-Double-Tap": @"固定雙指·無名指雙擊",
            @"Two-Fix One-Slide-Up": @"固定雙指·單指上滑",
            @"Two-Fix One-Slide-Down": @"固定雙指·單指下滑",
            @"Two-Fix One-Slide-Left": @"固定雙指·單指左滑",
            @"Two-Fix One-Slide-Right": @"固定雙指·單指右滑",
            @"Three-Finger Tap": @"三指輕點",
            @"Three-Finger Click": @"三指點按",
            @"Three-Finger Pinch-In": @"三指捏合",
            @"Three-Finger Pinch-Out": @"三指張開",
            @"Three-Swipe-Up": @"三指上輕掃",
            @"Three-Swipe-Down": @"三指下輕掃",
            @"Three-Swipe-Left": @"三指左輕掃",
            @"Three-Swipe-Right": @"三指右輕掃",
            @"Four-Finger Tap": @"四指輕點",
            @"Four-Finger Click": @"四指點按",
            @"Four-Swipe-Up": @"四指上輕掃",
            @"Four-Swipe-Down": @"四指下輕掃",
            @"Four-Swipe-Left": @"四指左輕掃",
            @"Four-Swipe-Right": @"四指右輕掃",
            @"Pinky-To-Index": @"小指劃向食指",
            @"Index-To-Pinky": @"食指劃向小指",
            @"Left-Side Scroll": @"左側邊緣滾動",
            @"Right-Side Scroll": @"右側邊緣滾動",
            @"All Unassigned Gestures": @"所有未分配手勢",
            @"Middle-Fix Index-Near-Tap": @"固定中指·食指近端輕點",
            @"Middle-Fix Index-Far-Tap": @"固定中指·食指遠端輕點",
            @"Index-Fix Middle-Near-Tap": @"固定食指·中指近端輕點",
            @"Index-Fix Middle-Far-Tap": @"固定食指·中指遠端輕點",
            @"Middle-Fix Index-Slide-Out": @"固定中指·食指外滑",
            @"Middle-Fix Index-Slide-In": @"固定中指·食指內滑",
            @"Index-Fix Middle-Slide-Out": @"固定食指·中指外滑",
            @"Index-Fix Middle-Slide-In": @"固定食指·中指內滑",
            @"V-Shape": @"V形手勢",
            @"Middle Click": @"滑鼠中鍵點擊",
            @"Thumb": @"大拇指手勢",
            @"Up": @"向上劃",
            @"Down": @"向下劃",
            @"Left": @"向左劃",
            @"Right": @"向右劃",
            @"Left-Right": @"先左後右劃",
            @"Right-Left": @"先右後左劃",
            @"Up-Left": @"先上後左劃",
            @"Up-Right": @"先上後右劃",
            @"Left-Up": @"先左後上劃",
            @"Right-Up": @"先右後上劃",
            @"/ Up": @"右上斜劃 (/) 上",
            @"/ Down": @"右上斜劃 (/) 下",
            @"\\ Up": @"左上斜劃 (\\) 上",
            @"\\ Down": @"左上斜劃 (\\) 下"
        };

        NSDictionary *gestureJa = @{
            @"One-Fix Left-Tap": @"1本指固定・左タップ",
            @"One-Fix Right-Tap": @"1本指固定・右タップ",
            @"One-Fix One-Slide": @"1本指固定・1本指スライド",
            @"One-Fix Two-Slide-Up": @"1本指固定・2本指上スライド",
            @"One-Fix Two-Slide-Down": @"1本指固定・2本指下スライド",
            @"One-Fix-Press Two-Slide-Up": @"1本指押し込み・2本指上スライド",
            @"One-Fix-Press Two-Slide-Down": @"1本指押し込み・2本指下スライド",
            @"Two-Fix Index-Double-Tap": @"2本指固定・人差し指ダブルタップ",
            @"Two-Fix Middle-Double-Tap": @"2本指固定・中指ダブルタップ",
            @"Two-Fix Ring-Double-Tap": @"2本指固定・薬指ダブルタップ",
            @"Two-Fix One-Slide-Up": @"2本指固定・1本指上スライド",
            @"Two-Fix One-Slide-Down": @"2本指固定・1本指下スライド",
            @"Two-Fix One-Slide-Left": @"2本指固定・1本指左スライド",
            @"Two-Fix One-Slide-Right": @"2本指固定・1本指右スライド",
            @"Three-Finger Tap": @"3本指タップ",
            @"Three-Finger Click": @"3本指クリック",
            @"Three-Finger Pinch-In": @"3本指ピンチイン",
            @"Three-Finger Pinch-Out": @"3本指ピンチアウト",
            @"Three-Swipe-Up": @"3本指上スワイプ",
            @"Three-Swipe-Down": @"3本指下スワイプ",
            @"Three-Swipe-Left": @"3本指左スワイプ",
            @"Three-Swipe-Right": @"3本指右スワイプ",
            @"Four-Finger Tap": @"4本指タップ",
            @"Four-Finger Click": @"4本指クリック",
            @"Four-Swipe-Up": @"4本指上スワイプ",
            @"Four-Swipe-Down": @"4本指下スワイプ",
            @"Four-Swipe-Left": @"4本指左スワイプ",
            @"Four-Swipe-Right": @"4本指右スワイプ",
            @"Pinky-To-Index": @"小指から人差し指へスライド",
            @"Index-To-Pinky": @"人差し指から小指へスライド",
            @"Left-Side Scroll": @"左端スクロール",
            @"Right-Side Scroll": @"右端スクロール",
            @"All Unassigned Gestures": @"未割り当てのジェスチャーすべて",
            @"Middle-Fix Index-Near-Tap": @"中指固定・人差し指手前タップ",
            @"Middle-Fix Index-Far-Tap": @"中指固定・人差し指奥タップ",
            @"Index-Fix Middle-Near-Tap": @"人差し指固定・中指手前タップ",
            @"Index-Fix Middle-Far-Tap": @"人差し指固定・中指奥タップ",
            @"Middle-Fix Index-Slide-Out": @"中指固定・人差し指外スライド",
            @"Middle-Fix Index-Slide-In": @"中指固定・人差し指内スライド",
            @"Index-Fix Middle-Slide-Out": @"人差し指固定・中指外スライド",
            @"Index-Fix Middle-Slide-In": @"人差し指固定・中指内スライド",
            @"V-Shape": @"V字ジェスチャー",
            @"Middle Click": @"中クリック",
            @"Thumb": @"親指ジェスチャー",
            @"Up": @"上へ描く",
            @"Down": @"下へ描く",
            @"Left": @"左へ描く",
            @"Right": @"右へ描く",
            @"Left-Right": @"左から右へ描く",
            @"Right-Left": @"右から左へ描く",
            @"Up-Left": @"上から左へ描く",
            @"Up-Right": @"上から右へ描く",
            @"Left-Up": @"左から上へ描く",
            @"Right-Up": @"右から上へ描く",
            @"/ Up": @"斜め右上 (/) 上",
            @"/ Down": @"斜め右上 (/) 下",
            @"\\ Up": @"斜め左上 (\\) 上",
            @"\\ Down": @"斜め左上 (\\) 下"
        };

        NSDictionary *gestureKo = @{
            @"One-Fix Left-Tap": @"한 손가락 고정·왼쪽 탭",
            @"One-Fix Right-Tap": @"한 손가락 고정·오른쪽 탭",
            @"One-Fix One-Slide": @"한 손가락 고정·한 손가락 슬라이드",
            @"One-Fix Two-Slide-Up": @"한 손가락 고정·두 손가락 위로 슬라이드",
            @"One-Fix Two-Slide-Down": @"한 손가락 고정·두 손가락 아래로 슬라이드",
            @"One-Fix-Press Two-Slide-Up": @"한 손가락 누름·두 손가락 위로 슬라이드",
            @"One-Fix-Press Two-Slide-Down": @"한 손가락 누름·두 손가락 아래로 슬라이드",
            @"Two-Fix Index-Double-Tap": @"두 손가락 고정·검지 더블 탭",
            @"Two-Fix Middle-Double-Tap": @"두 손가락 고정·중지 더블 탭",
            @"Two-Fix Ring-Double-Tap": @"두 손가락 고정·약지 더블 탭",
            @"Two-Fix One-Slide-Up": @"두 손가락 고정·한 손가락 위로 슬라이드",
            @"Two-Fix One-Slide-Down": @"두 손가락 고정·한 손가락 아래로 슬라이드",
            @"Two-Fix One-Slide-Left": @"두 손가락 고정·한 손가락 왼쪽 슬라이드",
            @"Two-Fix One-Slide-Right": @"두 손가락 고정·한 손가락 오른쪽 슬라이드",
            @"Three-Finger Tap": @"세 손가락 탭",
            @"Three-Finger Click": @"세 손가락 클릭",
            @"Three-Finger Pinch-In": @"세 손가락 오므리기",
            @"Three-Finger Pinch-Out": @"세 손가락 펼치기",
            @"Three-Swipe-Up": @"세 손가락 위로 스와이프",
            @"Three-Swipe-Down": @"세 손가락 아래로 스와이프",
            @"Three-Swipe-Left": @"세 손가락 왼쪽 스와이프",
            @"Three-Swipe-Right": @"세 손가락 오른쪽 스와이프",
            @"Four-Finger Tap": @"네 손가락 탭",
            @"Four-Finger Click": @"네 손가락 클릭",
            @"Four-Swipe-Up": @"네 손가락 위로 스와이프",
            @"Four-Swipe-Down": @"네 손가락 아래로 스와이프",
            @"Four-Swipe-Left": @"네 손가락 왼쪽 스와이프",
            @"Four-Swipe-Right": @"네 손가락 오른쪽 스와이프",
            @"Pinky-To-Index": @"새끼에서 검지로 슬라이드",
            @"Index-To-Pinky": @"검지에서 새끼로 슬라이드",
            @"Left-Side Scroll": @"왼쪽 가장자리 스크롤",
            @"Right-Side Scroll": @"오른쪽 가장자리 스크롤",
            @"All Unassigned Gestures": @"지정되지 않은 모든 제스처",
            @"Middle-Fix Index-Near-Tap": @"중지 고정·검지 앞쪽 탭",
            @"Middle-Fix Index-Far-Tap": @"중지 고정·검지 뒤쪽 탭",
            @"Index-Fix Middle-Near-Tap": @"검지 고정·중지 앞쪽 탭",
            @"Index-Fix Middle-Far-Tap": @"검지 고정·중지 뒤쪽 탭",
            @"Middle-Fix Index-Slide-Out": @"중지 고정·검지 바깥 슬라이드",
            @"Middle-Fix Index-Slide-In": @"중지 고정·검지 안쪽 슬라이드",
            @"Index-Fix Middle-Slide-Out": @"검지 고정·중지 바깥 슬라이드",
            @"Index-Fix Middle-Slide-In": @"검지 고정·중지 안쪽 슬라이드",
            @"V-Shape": @"V자형 제스처",
            @"Middle Click": @"가운데 클릭",
            @"Thumb": @"엄지 제스처",
            @"Up": @"위로 그리기",
            @"Down": @"아래로 그리기",
            @"Left": @"왼쪽으로 그리기",
            @"Right": @"오른쪽으로 그리기",
            @"Left-Right": @"좌우로 그리기",
            @"Right-Left": @"우좌로 그리기",
            @"Up-Left": @"위에서 왼쪽으로",
            @"Up-Right": @"위에서 오른쪽으로",
            @"Left-Up": @"왼쪽에서 위로",
            @"Right-Up": @"오른쪽에서 위로",
            @"/ Up": @"우상향 대각선 (/) 위",
            @"/ Down": @"우상향 대각선 (/) 아래",
            @"\\ Up": @"좌상향 대각선 (\\) 위",
            @"\\ Down": @"좌상향 대각선 (\\) 아래"
        };

        NSDictionary *gestureDe = @{
            @"One-Fix Left-Tap": @"1-Finger-Fix: Linker Tipp",
            @"One-Fix Right-Tap": @"1-Finger-Fix: Rechter Tipp",
            @"One-Fix One-Slide": @"1-Finger-Fix: 1 Finger Schieben",
            @"One-Fix Two-Slide-Up": @"1-Finger-Fix: 2 Finger nach oben",
            @"One-Fix Two-Slide-Down": @"1-Finger-Fix: 2 Finger nach unten",
            @"One-Fix-Press Two-Slide-Up": @"1 Finger gedrückt: 2 nach oben",
            @"One-Fix-Press Two-Slide-Down": @"1 Finger gedrückt: 2 nach unten",
            @"Two-Fix Index-Double-Tap": @"2-Finger-Fix: Zeigefinger Doppeltipp",
            @"Two-Fix Middle-Double-Tap": @"2-Finger-Fix: Mittelfinger Doppeltipp",
            @"Two-Fix Ring-Double-Tap": @"2-Finger-Fix: Ringfinger Doppeltipp",
            @"Two-Fix One-Slide-Up": @"2-Finger-Fix: 1 Finger nach oben",
            @"Two-Fix One-Slide-Down": @"2-Finger-Fix: 1 Finger nach unten",
            @"Two-Fix One-Slide-Left": @"2-Finger-Fix: 1 Finger nach links",
            @"Two-Fix One-Slide-Right": @"2-Finger-Fix: 1 Finger nach rechts",
            @"Three-Finger Tap": @"Drei-Finger-Tipp",
            @"Three-Finger Click": @"Drei-Finger-Klick",
            @"Three-Finger Pinch-In": @"Drei Finger zusammenziehen",
            @"Three-Finger Pinch-Out": @"Drei Finger aufziehen",
            @"Three-Swipe-Up": @"Drei Finger Wischen aufwärts",
            @"Three-Swipe-Down": @"Drei Finger Wischen abwärts",
            @"Three-Swipe-Left": @"Drei Finger Wischen links",
            @"Three-Swipe-Right": @"Drei Finger Wischen rechts",
            @"Four-Finger Tap": @"Vier-Finger-Tipp",
            @"Four-Finger Click": @"Vier-Finger-Klick",
            @"Four-Swipe-Up": @"Vier Finger Wischen aufwärts",
            @"Four-Swipe-Down": @"Vier Finger Wischen abwärts",
            @"Four-Swipe-Left": @"Vier Finger Wischen links",
            @"Four-Swipe-Right": @"Vier Finger Wischen rechts",
            @"Pinky-To-Index": @"Kleiner Finger zu Zeigefinger",
            @"Index-To-Pinky": @"Zeigefinger zu kleiner Finger",
            @"Left-Side Scroll": @"Linker Rand Scrollen",
            @"Right-Side Scroll": @"Rechter Rand Scrollen",
            @"All Unassigned Gestures": @"Alle nicht zugewiesenen Gesten",
            @"Middle-Fix Index-Near-Tap": @"Mittelfinger fixiert: Zeigefinger nah",
            @"Middle-Fix Index-Far-Tap": @"Mittelfinger fixiert: Zeigefinger fern",
            @"Index-Fix Middle-Near-Tap": @"Zeigefinger fixiert: Mittelfinger nah",
            @"Index-Fix Middle-Far-Tap": @"Zeigefinger fixiert: Mittelfinger fern",
            @"Middle-Fix Index-Slide-Out": @"Mittelfinger fixiert: Zeigefinger außen",
            @"Middle-Fix Index-Slide-In": @"Mittelfinger fixiert: Zeigefinger innen",
            @"Index-Fix Middle-Slide-Out": @"Zeigefinger fixiert: Mittelfinger außen",
            @"Index-Fix Middle-Slide-In": @"Zeigefinger fixiert: Mittelfinger innen",
            @"V-Shape": @"V-Form Geste",
            @"Middle Click": @"Mittelklick",
            @"Thumb": @"Daumengeste",
            @"Up": @"Nach oben",
            @"Down": @"Nach unten",
            @"Left": @"Nach links",
            @"Right": @"Nach rechts",
            @"Left-Right": @"Links-Rechts",
            @"Right-Left": @"Rechts-Links",
            @"Up-Left": @"Oben-Links",
            @"Up-Right": @"Oben-Rechts",
            @"Left-Up": @"Links-Oben",
            @"Right-Up": @"Rechts-Oben",
            @"/ Up": @"Diagonale (/) Oben",
            @"/ Down": @"Diagonale (/) Unten",
            @"\\ Up": @"Diagonale (\\) Oben",
            @"\\ Down": @"Diagonale (\\) Unten"
        };

        NSDictionary *gestureFr = @{
            @"One-Fix Left-Tap": @"1 doigt fixe · Tape gauche",
            @"One-Fix Right-Tap": @"1 doigt fixe · Tape droite",
            @"One-Fix One-Slide": @"1 doigt fixe · Glissement 1 doigt",
            @"One-Fix Two-Slide-Up": @"1 doigt fixe · 2 doigts haut",
            @"One-Fix Two-Slide-Down": @"1 doigt fixe · 2 doigts bas",
            @"One-Fix-Press Two-Slide-Up": @"1 doigt appuyé · 2 doigts haut",
            @"One-Fix-Press Two-Slide-Down": @"1 doigt appuyé · 2 doigts bas",
            @"Two-Fix Index-Double-Tap": @"2 doigts fixes · Double-tape index",
            @"Two-Fix Middle-Double-Tap": @"2 doigts fixes · Double-tape majeur",
            @"Two-Fix Ring-Double-Tap": @"2 doigts fixes · Double-tape annulaire",
            @"Two-Fix One-Slide-Up": @"2 doigts fixes · 1 doigt haut",
            @"Two-Fix One-Slide-Down": @"2 doigts fixes · 1 doigt bas",
            @"Two-Fix One-Slide-Left": @"2 doigts fixes · 1 doigt gauche",
            @"Two-Fix One-Slide-Right": @"2 doigts fixes · 1 doigt droite",
            @"Three-Finger Tap": @"Tape à 3 doigts",
            @"Three-Finger Click": @"Clic à 3 doigts",
            @"Three-Finger Pinch-In": @"Pincement à 3 doigts",
            @"Three-Finger Pinch-Out": @"Écartement à 3 doigts",
            @"Three-Swipe-Up": @"Balayage 3 doigts haut",
            @"Three-Swipe-Down": @"Balayage 3 doigts bas",
            @"Three-Swipe-Left": @"Balayage 3 doigts gauche",
            @"Three-Swipe-Right": @"Balayage 3 doigts droite",
            @"Four-Finger Tap": @"Tape à 4 doigts",
            @"Four-Finger Click": @"Clic à 4 doigts",
            @"Four-Swipe-Up": @"Balayage 4 doigts haut",
            @"Four-Swipe-Down": @"Balayage 4 doigts bas",
            @"Four-Swipe-Left": @"Balayage 4 doigts gauche",
            @"Four-Swipe-Right": @"Balayage 4 doigts droite",
            @"Pinky-To-Index": @"Auriculaire vers index",
            @"Index-To-Pinky": @"Index vers auriculaire",
            @"Left-Side Scroll": @"Défilement bord gauche",
            @"Right-Side Scroll": @"Défilement bord droit",
            @"All Unassigned Gestures": @"Tous les gestes non assignés",
            @"Middle-Fix Index-Near-Tap": @"Majeur fixe · Index proche",
            @"Middle-Fix Index-Far-Tap": @"Majeur fixe · Index éloigné",
            @"Index-Fix Middle-Near-Tap": @"Index fixe · Majeur proche",
            @"Index-Fix Middle-Far-Tap": @"Index fixe · Majeur éloigné",
            @"Middle-Fix Index-Slide-Out": @"Majeur fixe · Index extérieur",
            @"Middle-Fix Index-Slide-In": @"Majeur fixe · Index intérieur",
            @"Index-Fix Middle-Slide-Out": @"Index fixe · Majeur extérieur",
            @"Index-Fix Middle-Slide-In": @"Index fixe · Majeur intérieur",
            @"V-Shape": @"Geste en V",
            @"Middle Click": @"Clic du milieu",
            @"Thumb": @"Geste du pouce",
            @"Up": @"Vers le haut",
            @"Down": @"Vers le bas",
            @"Left": @"Vers la gauche",
            @"Right": @"Vers la droite",
            @"Left-Right": @"Gauche-Droite",
            @"Right-Left": @"Droite-Gauche",
            @"Up-Left": @"Haut-Gauche",
            @"Up-Right": @"Haut-Droite",
            @"Left-Up": @"Gauche-Haut",
            @"Right-Up": @"Droite-Haut",
            @"/ Up": @"Diagonale (/) Haut",
            @"/ Down": @"Diagonale (/) Bas",
            @"\\ Up": @"Diagonale (\\) Haut",
            @"\\ Down": @"Diagonale (\\) Bas"
        };

        NSDictionary *gestureEs = @{
            @"One-Fix Left-Tap": @"1 dedo fijo · Toque izquierdo",
            @"One-Fix Right-Tap": @"1 dedo fijo · Toque derecho",
            @"One-Fix One-Slide": @"1 dedo fijo · Deslizar 1 dedo",
            @"One-Fix Two-Slide-Up": @"1 dedo fijo · 2 dedos arriba",
            @"One-Fix Two-Slide-Down": @"1 dedo fijo · 2 dedos abajo",
            @"One-Fix-Press Two-Slide-Up": @"1 dedo pulsado · 2 dedos arriba",
            @"One-Fix-Press Two-Slide-Down": @"1 dedo pulsado · 2 dedos abajo",
            @"Two-Fix Index-Double-Tap": @"2 dedos fijos · Doble toque índice",
            @"Two-Fix Middle-Double-Tap": @"2 dedos fijos · Doble toque medio",
            @"Two-Fix Ring-Double-Tap": @"2 dedos fijos · Doble toque anular",
            @"Two-Fix One-Slide-Up": @"2 dedos fijos · 1 dedo arriba",
            @"Two-Fix One-Slide-Down": @"2 dedos fijos · 1 dedo abajo",
            @"Two-Fix One-Slide-Left": @"2 dedos fijos · 1 dedo izquierda",
            @"Two-Fix One-Slide-Right": @"2 dedos fijos · 1 dedo derecha",
            @"Three-Finger Tap": @"Toque con 3 dedos",
            @"Three-Finger Click": @"Clic con 3 dedos",
            @"Three-Finger Pinch-In": @"Pellizcar con 3 dedos",
            @"Three-Finger Pinch-Out": @"Separar con 3 dedos",
            @"Three-Swipe-Up": @"Deslizar 3 dedos arriba",
            @"Three-Swipe-Down": @"Deslizar 3 dedos abajo",
            @"Three-Swipe-Left": @"Deslizar 3 dedos izquierda",
            @"Three-Swipe-Right": @"Deslizar 3 dedos derecha",
            @"Four-Finger Tap": @"Toque con 4 dedos",
            @"Four-Finger Click": @"Clic con 4 dedos",
            @"Four-Swipe-Up": @"Deslizar 4 dedos arriba",
            @"Four-Swipe-Down": @"Deslizar 4 dedos abajo",
            @"Four-Swipe-Left": @"Deslizar 4 dedos izquierda",
            @"Four-Swipe-Right": @"Deslizar 4 dedos derecha",
            @"Pinky-To-Index": @"Meñique a índice",
            @"Index-To-Pinky": @"Índice a meñique",
            @"Left-Side Scroll": @"Desplazamiento borde izquierdo",
            @"Right-Side Scroll": @"Desplazamiento borde derecho",
            @"All Unassigned Gestures": @"Todos los gestos no asignados",
            @"Middle-Fix Index-Near-Tap": @"Medio fijo · Índice cercano",
            @"Middle-Fix Index-Far-Tap": @"Medio fijo · Índice lejano",
            @"Index-Fix Middle-Near-Tap": @"Índice fijo · Medio cercano",
            @"Index-Fix Middle-Far-Tap": @"Índice fijo · Medio lejano",
            @"Middle-Fix Index-Slide-Out": @"Medio fijo · Índice hacia fuera",
            @"Middle-Fix Index-Slide-In": @"Medio fijo · Índice hacia dentro",
            @"Index-Fix Middle-Slide-Out": @"Índice fijo · Medio hacia fuera",
            @"Index-Fix Middle-Slide-In": @"Índice fijo · Medio hacia dentro",
            @"V-Shape": @"Gesto en V",
            @"Middle Click": @"Clic central",
            @"Thumb": @"Gesto del pulgar",
            @"Up": @"Hacia arriba",
            @"Down": @"Hacia abajo",
            @"Left": @"Hacia la izquierda",
            @"Right": @"Hacia la derecha",
            @"Left-Right": @"Izquierda-Derecha",
            @"Right-Left": @"Derecha-Izquierda",
            @"Up-Left": @"Arriba-Izquierda",
            @"Up-Right": @"Arriba-Derecha",
            @"Left-Up": @"Izquierda-Arriba",
            @"Right-Up": @"Derecha-Arriba",
            @"/ Up": @"Diagonal (/) Arriba",
            @"/ Down": @"Diagonal (/) Abajo",
            @"\\ Up": @"Diagonal (\\) Arriba",
            @"\\ Down": @"Diagonal (\\) Abajo"
        };

        gestureDictByLang = [@{
            @"zh-Hans": gestureZhHans,
            @"zh-Hant": gestureZhHant,
            @"ja": gestureJa,
            @"ko": gestureKo,
            @"de": gestureDe,
            @"fr": gestureFr,
            @"es": gestureEs
        } copy];

        // MARK: - Action Translations
        NSDictionary *actionZhHans = @{
            @"Previous Tab": @"上一标签页",
            @"Next Tab": @"下一标签页",
            @"Move / Resize": @"移动 / 调整窗口大小",
            @"Close / Close Tab": @"关闭窗口 / 关闭标签页",
            @"Quit": @"退出应用程序",
            @"Refresh": @"刷新页面",
            @"Middle Click": @"鼠标中键点击",
            @"Maximize Left": @"靠左分屏 / 最大化",
            @"Maximize Right": @"靠右分屏 / 最大化",
            @"Maximize": @"窗口最大化",
            @"Un-Maximize": @"还原窗口大小",
            @"Launch Browser": @"打开默认浏览器",
            @"Launch Finder": @"打开访达 (Finder)",
            @"New": @"新建",
            @"Open": @"打开",
            @"Save": @"保存",
            @"New Tab": @"新建标签页",
            @"Copy": @"拷贝",
            @"Paste": @"粘贴",
            @"Open Link in New Tab": @"在新标签页中打开链接",
            @"Open File...": @"打开指定文件...",
            @"Run Script...": @"触发脚本...",
            @"Open Website...": @"打开指定网址..."
        };

        NSDictionary *actionZhHant = @{
            @"Previous Tab": @"上一個分頁",
            @"Next Tab": @"下一個分頁",
            @"Move / Resize": @"移動 / 調整視窗大小",
            @"Close / Close Tab": @"關閉視窗 / 關閉分頁",
            @"Quit": @"結束應用程式",
            @"Refresh": @"重新整理",
            @"Middle Click": @"滑鼠中鍵點擊",
            @"Maximize Left": @"靠左分螢幕 / 最大化",
            @"Maximize Right": @"靠右分螢幕 / 最大化",
            @"Maximize": @"視窗最大化",
            @"Un-Maximize": @"還原視窗大小",
            @"Launch Browser": @"開啟預設瀏覽器",
            @"Launch Finder": @"開啟訪達 (Finder)",
            @"New": @"新增",
            @"Open": @"開啟",
            @"Save": @"儲存",
            @"New Tab": @"新增分頁",
            @"Copy": @"拷貝",
            @"Paste": @"貼上",
            @"Open Link in New Tab": @"在新增分頁中開啟連結",
            @"Open File...": @"開啟指定檔案...",
            @"Run Script...": @"觸發指令碼...",
            @"Open Website...": @"開啟指定網站..."
        };

        NSDictionary *actionJa = @{
            @"Previous Tab": @"前のタブ",
            @"Next Tab": @"次のタブ",
            @"Move / Resize": @"ウィンドウ移動 / リサイズ",
            @"Close / Close Tab": @"閉じる / タブを閉じる",
            @"Quit": @"終了",
            @"Refresh": @"再読み込み",
            @"Middle Click": @"中クリック",
            @"Maximize Left": @"左側に最大化",
            @"Maximize Right": @"右側に最大化",
            @"Maximize": @"最大化",
            @"Un-Maximize": @"元のサイズに戻す",
            @"Launch Browser": @"ブラウザを起動",
            @"Launch Finder": @"Finder を開く",
            @"New": @"新規作成",
            @"Open": @"開く",
            @"Save": @"保存",
            @"New Tab": @"新規タブ",
            @"Copy": @"コピー",
            @"Paste": @"貼り付け",
            @"Open Link in New Tab": @"リンクを新規タブで開く",
            @"Open File...": @"ファイルを開く...",
            @"Run Script...": @"スクリプトを実行...",
            @"Open Website...": @"ウェブサイトを開く..."
        };

        NSDictionary *actionKo = @{
            @"Previous Tab": @"이전 탭",
            @"Next Tab": @"다음 탭",
            @"Move / Resize": @"창 이동 / 크기 조절",
            @"Close / Close Tab": @"창 닫기 / 탭 닫기",
            @"Quit": @"종료",
            @"Refresh": @"새로고침",
            @"Middle Click": @"가운데 클릭",
            @"Maximize Left": @"화면 왼쪽 최대화",
            @"Maximize Right": @"화면 오른쪽 최대화",
            @"Maximize": @"최대화",
            @"Un-Maximize": @"원래 크기로 복원",
            @"Launch Browser": @"브라우저 실행",
            @"Launch Finder": @"Finder 열기",
            @"New": @"새로 만들기",
            @"Open": @"열기",
            @"Save": @"저장",
            @"New Tab": @"새 탭",
            @"Copy": @"복사",
            @"Paste": @"붙여넣기",
            @"Open Link in New Tab": @"새 탭에서 링크 열기",
            @"Open File...": @"파일 열기...",
            @"Run Script...": @"스크립트 실행...",
            @"Open Website...": @"웹사이트 열기..."
        };

        NSDictionary *actionDe = @{
            @"Previous Tab": @"Vorheriger Tab",
            @"Next Tab": @"Nächster Tab",
            @"Move / Resize": @"Fenster bewegen / skalieren",
            @"Close / Close Tab": @"Schließen / Tab schließen",
            @"Quit": @"Beenden",
            @"Refresh": @"Neu laden",
            @"Middle Click": @"Mittelklick",
            @"Maximize Left": @"Links maximieren",
            @"Maximize Right": @"Rechts maximieren",
            @"Maximize": @"Maximieren",
            @"Un-Maximize": @"Wiederherstellen",
            @"Launch Browser": @"Browser öffnen",
            @"Launch Finder": @"Finder öffnen",
            @"New": @"Neu",
            @"Open": @"Öffnen",
            @"Save": @"Speichern",
            @"New Tab": @"Neuer Tab",
            @"Copy": @"Kopieren",
            @"Paste": @"Einsetzen",
            @"Open Link in New Tab": @"Link in neuem Tab öffnen",
            @"Open File...": @"Datei öffnen...",
            @"Run Script...": @"Skript ausführen...",
            @"Open Website...": @"Website öffnen..."
        };

        NSDictionary *actionFr = @{
            @"Previous Tab": @"Onglet précédent",
            @"Next Tab": @"Onglet suivant",
            @"Move / Resize": @"Déplacer / Redimensionner",
            @"Close / Close Tab": @"Fermer / Fermer l'onglet",
            @"Quit": @"Quitter",
            @"Refresh": @"Actualiser",
            @"Middle Click": @"Clic du milieu",
            @"Maximize Left": @"Maximiser à gauche",
            @"Maximize Right": @"Maximiser à droite",
            @"Maximize": @"Maximiser",
            @"Un-Maximize": @"Rétablir la taille",
            @"Launch Browser": @"Ouvrir le navigateur",
            @"Launch Finder": @"Ouvrir le Finder",
            @"New": @"Nouveau",
            @"Open": @"Ouvrir",
            @"Save": @"Enregistrer",
            @"New Tab": @"Nouvel onglet",
            @"Copy": @"Copier",
            @"Paste": @"Coller",
            @"Open Link in New Tab": @"Ouvrir le lien dans un nouvel onglet",
            @"Open File...": @"Ouvrir un fichier...",
            @"Run Script...": @"Exécuter le script...",
            @"Open Website...": @"Ouvrir un site web..."
        };

        NSDictionary *actionEs = @{
            @"Previous Tab": @"Pestaña anterior",
            @"Next Tab": @"Pestaña siguiente",
            @"Move / Resize": @"Mover / Cambiar tamaño",
            @"Close / Close Tab": @"Cerrar / Cerrar pestaña",
            @"Quit": @"Salir",
            @"Refresh": @"Recargar",
            @"Middle Click": @"Clic central",
            @"Maximize Left": @"Maximizar a la izquierda",
            @"Maximize Right": @"Maximizar a la derecha",
            @"Maximize": @"Maximizar",
            @"Un-Maximize": @"Restaurar tamaño",
            @"Launch Browser": @"Abrir navegador",
            @"Launch Finder": @"Abrir Finder",
            @"New": @"Nuevo",
            @"Open": @"Abrir",
            @"Save": @"Guardar",
            @"New Tab": @"Nueva pestaña",
            @"Copy": @"Copiar",
            @"Paste": @"Pegar",
            @"Open Link in New Tab": @"Abrir enlace en nueva pestaña",
            @"Open File...": @"Abrir archivo...",
            @"Run Script...": @"Ejecutar script...",
            @"Open Website...": @"Abrir sitio web..."
        };

        actionDictByLang = [@{
            @"zh-Hans": actionZhHans,
            @"zh-Hant": actionZhHant,
            @"ja": actionJa,
            @"ko": actionKo,
            @"de": actionDe,
            @"fr": actionFr,
            @"es": actionEs
        } copy];

        // MARK: - Build Universal Reverse Maps
        NSMutableDictionary *revUI = [NSMutableDictionary dictionary];
        for (NSString *lang in uiDictByLang) {
            NSDictionary *d = uiDictByLang[lang];
            for (NSString *key in d) {
                NSString *trans = d[key];
                if (trans.length > 0) {
                    revUI[trans] = key;
                }
            }
        }
        reverseUIMap = [revUI copy];

        NSMutableDictionary *revGestures = [NSMutableDictionary dictionary];
        for (NSString *lang in gestureDictByLang) {
            NSDictionary *d = gestureDictByLang[lang];
            for (NSString *key in d) {
                NSString *trans = d[key];
                if (trans.length > 0) {
                    revGestures[trans] = key;
                }
            }
        }
        reverseGestureMap = [revGestures copy];

        NSMutableDictionary *revActions = [NSMutableDictionary dictionary];
        for (NSString *lang in actionDictByLang) {
            NSDictionary *d = actionDictByLang[lang];
            for (NSString *key in d) {
                NSString *trans = d[key];
                if (trans.length > 0) {
                    revActions[trans] = key;
                }
            }
        }
        reverseActionMap = [revActions copy];
    }
}

+ (NSArray<NSDictionary<NSString *, NSString *> *> *)supportedLanguages {
    return @[
        @{ @"code": @"auto", @"name": @"Follow System", @"native": [self localizedString:@"Follow System"] },
        @{ @"code": @"en", @"name": @"English", @"native": @"English" },
        @{ @"code": @"zh-Hans", @"name": @"Simplified Chinese", @"native": @"简体中文" },
        @{ @"code": @"zh-Hant", @"name": @"Traditional Chinese", @"native": @"繁體中文" },
        @{ @"code": @"ja", @"name": @"Japanese", @"native": @"日本語" },
        @{ @"code": @"ko", @"name": @"Korean", @"native": @"한국어" },
        @{ @"code": @"de", @"name": @"German", @"native": @"Deutsch" },
        @{ @"code": @"fr", @"name": @"French", @"native": @"Français" },
        @{ @"code": @"es", @"name": @"Spanish", @"native": @"Español" }
    ];
}

+ (NSString *)currentLanguage {
    NSString *lang = [settings objectForKey:@"Language"];
    if (!lang || [lang isEqualToString:@"auto"] || [lang length] == 0) {
        NSArray *preferred = [NSLocale preferredLanguages];
        if (preferred.count > 0) {
            NSString *first = [preferred firstObject];
            if ([first hasPrefix:@"zh-Hant"] || [first hasPrefix:@"zh-TW"] || [first hasPrefix:@"zh-HK"]) {
                return @"zh-Hant";
            }
            if ([first hasPrefix:@"zh"]) {
                return @"zh-Hans";
            }
            if ([first hasPrefix:@"ja"]) {
                return @"ja";
            }
            if ([first hasPrefix:@"ko"]) {
                return @"ko";
            }
            if ([first hasPrefix:@"de"]) {
                return @"de";
            }
            if ([first hasPrefix:@"fr"]) {
                return @"fr";
            }
            if ([first hasPrefix:@"es"]) {
                return @"es";
            }
        }
        return @"en";
    }
    return lang;
}

+ (void)setLanguage:(NSString *)language {
    [Settings setKey:@"Language" with:language];
}

+ (BOOL)isChinese {
    return [[self currentLanguage] hasPrefix:@"zh"];
}

+ (NSString *)localizedString:(NSString *)key {
    if (!key || key.length == 0) return @"";
    NSString *lang = [self currentLanguage];
    if ([lang isEqualToString:@"en"]) return key;

    // Check UI dict for current language
    NSDictionary *uiMap = uiDictByLang[lang];
    NSString *val = [uiMap objectForKey:key];
    if (val) return val;

    // Check gesture dict
    NSDictionary *gMap = gestureDictByLang[lang];
    val = [gMap objectForKey:key];
    if (val) return val;

    // Check action dict
    NSDictionary *aMap = actionDictByLang[lang];
    val = [aMap objectForKey:key];
    if (val) return val;

    // If key itself was in another translated language, resolve back to canonical first
    NSString *canonical = [self canonicalUIString:key];
    if (canonical && ![canonical isEqualToString:key]) {
        val = [uiMap objectForKey:canonical];
        if (val) return val;
        val = [gMap objectForKey:canonical];
        if (val) return val;
        val = [aMap objectForKey:canonical];
        if (val) return val;
        return canonical;
    }

    return key;
}

+ (NSString *)localizedGestureName:(NSString *)gesture {
    if (!gesture || gesture.length == 0) return @"";
    NSString *lang = [self currentLanguage];
    if ([lang isEqualToString:@"en"]) {
        NSString *canonical = [self canonicalGestureName:gesture];
        return canonical ? canonical : gesture;
    }

    NSDictionary *gMap = gestureDictByLang[lang];
    NSString *val = [gMap objectForKey:gesture];
    if (val) return val;

    // Resolve via reverse map if passed a localized name
    NSString *canonical = [self canonicalGestureName:gesture];
    if (canonical && ![canonical isEqualToString:gesture]) {
        val = [gMap objectForKey:canonical];
        if (val) return val;
        return canonical;
    }

    return gesture;
}

static NSString *extractInner(NSString *str, NSString *prefix, NSString *suffix) {
    if (!str || !prefix || !suffix) return nil;
    if ([str hasPrefix:prefix] && [str hasSuffix:suffix] && str.length > (prefix.length + suffix.length)) {
        NSUInteger start = prefix.length;
        NSUInteger len = str.length - prefix.length - suffix.length;
        return [str substringWithRange:NSMakeRange(start, len)];
    }
    return nil;
}

+ (NSString *)localizedActionName:(NSString *)action {
    if (!action || action.length == 0) return @"";
    NSString *lang = [self currentLanguage];

    // Dynamic pattern: Run "filename"
    NSString *runName = extractInner(action, @"Run \"", @"\"");
    if (runName) {
        if ([lang isEqualToString:@"zh-Hans"]) return [NSString stringWithFormat:@"运行 “%@”", runName];
        if ([lang isEqualToString:@"zh-Hant"]) return [NSString stringWithFormat:@"執行「%@」", runName];
        if ([lang isEqualToString:@"ja"]) return [NSString stringWithFormat:@"「%@」を実行", runName];
        if ([lang isEqualToString:@"ko"]) return [NSString stringWithFormat:@"\"%@\" 실행", runName];
        if ([lang isEqualToString:@"de"]) return [NSString stringWithFormat:@"„%@“ ausführen", runName];
        if ([lang isEqualToString:@"fr"]) return [NSString stringWithFormat:@"Exécuter «%@»", runName];
        if ([lang isEqualToString:@"es"]) return [NSString stringWithFormat:@"Ejecutar «%@»", runName];
        return action;
    }

    // Dynamic pattern: Open "filename"
    NSString *openName = extractInner(action, @"Open \"", @"\"");
    if (openName) {
        if ([lang isEqualToString:@"zh-Hans"]) return [NSString stringWithFormat:@"打开 “%@”", openName];
        if ([lang isEqualToString:@"zh-Hant"]) return [NSString stringWithFormat:@"開啟「%@」", openName];
        if ([lang isEqualToString:@"ja"]) return [NSString stringWithFormat:@"「%@」を開く", openName];
        if ([lang isEqualToString:@"ko"]) return [NSString stringWithFormat:@"\"%@\" 열기", openName];
        if ([lang isEqualToString:@"de"]) return [NSString stringWithFormat:@"„%@“ öffnen", openName];
        if ([lang isEqualToString:@"fr"]) return [NSString stringWithFormat:@"Ouvrir «%@»", openName];
        if ([lang isEqualToString:@"es"]) return [NSString stringWithFormat:@"Abrir «%@»", openName];
        return action;
    }

    if ([lang isEqualToString:@"en"]) {
        NSString *canonical = [self canonicalActionName:action];
        return canonical ? canonical : action;
    }

    NSDictionary *aMap = actionDictByLang[lang];
    NSString *val = [aMap objectForKey:action];
    if (val) return val;

    // Resolve via reverse map
    NSString *canonical = [self canonicalActionName:action];
    if (canonical && ![canonical isEqualToString:action]) {
        val = [aMap objectForKey:canonical];
        if (val) return val;
        return canonical;
    }

    return action;
}

+ (NSString *)canonicalGestureName:(NSString *)localizedGesture {
    if (!localizedGesture || localizedGesture.length == 0) return @"";
    NSString *val = [reverseGestureMap objectForKey:localizedGesture];
    return val ? val : localizedGesture;
}

+ (NSString *)canonicalActionName:(NSString *)localizedAction {
    if (!localizedAction || localizedAction.length == 0) return @"";

    // Dynamic pattern: Run "..."
    NSString *name = nil;
    if ((name = extractInner(localizedAction, @"运行 “", @"”"))) return [NSString stringWithFormat:@"Run \"%@\"", name];
    if ((name = extractInner(localizedAction, @"執行「", @"」"))) return [NSString stringWithFormat:@"Run \"%@\"", name];
    if ((name = extractInner(localizedAction, @"「", @"」を実行"))) return [NSString stringWithFormat:@"Run \"%@\"", name];
    if ((name = extractInner(localizedAction, @"\"", @"\" 실행"))) return [NSString stringWithFormat:@"Run \"%@\"", name];
    if ((name = extractInner(localizedAction, @"„", @"“ ausführen"))) return [NSString stringWithFormat:@"Run \"%@\"", name];
    if ((name = extractInner(localizedAction, @"Exécuter «", @"»"))) return [NSString stringWithFormat:@"Run \"%@\"", name];
    if ((name = extractInner(localizedAction, @"Ejecutar «", @"»"))) return [NSString stringWithFormat:@"Run \"%@\"", name];

    // Dynamic pattern: Open "..."
    if ((name = extractInner(localizedAction, @"打开 “", @"”"))) return [NSString stringWithFormat:@"Open \"%@\"", name];
    if ((name = extractInner(localizedAction, @"開啟「", @"」"))) return [NSString stringWithFormat:@"Open \"%@\"", name];
    if ((name = extractInner(localizedAction, @"「", @"」を開く"))) return [NSString stringWithFormat:@"Open \"%@\"", name];
    if ((name = extractInner(localizedAction, @"\"", @"\" 열기"))) return [NSString stringWithFormat:@"Open \"%@\"", name];
    if ((name = extractInner(localizedAction, @"„", @"“ öffnen"))) return [NSString stringWithFormat:@"Open \"%@\"", name];
    if ((name = extractInner(localizedAction, @"Ouvrir «", @"»"))) return [NSString stringWithFormat:@"Open \"%@\"", name];
    if ((name = extractInner(localizedAction, @"Abrir «", @"»"))) return [NSString stringWithFormat:@"Open \"%@\"", name];

    NSString *val = [reverseActionMap objectForKey:localizedAction];
    return val ? val : localizedAction;
}

+ (NSString *)canonicalUIString:(NSString *)localizedUI {
    if (!localizedUI || localizedUI.length == 0) return @"";
    NSString *val = [reverseUIMap objectForKey:localizedUI];
    return val ? val : localizedUI;
}

+ (BOOL)isScriptPath:(NSString *)path {
    if (!path || path.length == 0) return NO;
    NSString *ext = [[path pathExtension] lowercaseString];
    return [ext isEqualToString:@"sh"] ||
           [ext isEqualToString:@"zsh"] ||
           [ext isEqualToString:@"bash"] ||
           [ext isEqualToString:@"command"] ||
           [ext isEqualToString:@"scpt"] ||
           [ext isEqualToString:@"scptd"] ||
           [ext isEqualToString:@"applescript"] ||
           [ext isEqualToString:@"py"] ||
           [ext isEqualToString:@"rb"] ||
           [ext isEqualToString:@"pl"] ||
           [ext isEqualToString:@"js"];
}

@end
