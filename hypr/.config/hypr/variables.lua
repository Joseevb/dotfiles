local scheme = require 'scheme.current'
local mainMod = require('hypr-vars').mainMod or 'SUPER'
local mod = mainMod .. ' + '
local ctrlMod = 'CTRL + ' .. mainMod
local leftKey = ({ SUPER = 'SUPER_L', ALT = 'Alt_L', CTRL = 'Control_L', SHIFT = 'Shift_L' })[mainMod:upper()]
local modOnly = leftKey and mod .. leftKey or ''

return {
  ------------------
  ---- HYPRLAND ----
  ------------------

  -- Apps
  mainMod = mainMod,
  modOnly = modOnly,
  workspaceKeys = '1234567890',
  resizeStep = 10,
  terminal = 'foot',
  browser = 'firefox',
  editor = 'codium',
  fileExplorer = 'arke',
  audioSettings = 'pwvucontrol',

  -- Touchpad
  touchpadDisableTyping = true,
  touchpadScrollFactor = 0.3,
  gestureFingers = 3,
  workspaceSwipeFingers = 4,
  gestureFingersMore = 4,

  -- Blur
  blurEnabled = true,
  blurSpecialWs = false,
  blurPopups = true,
  blurInputMethods = true,
  blurSize = 8,
  blurPasses = 2,
  blurXray = false,

  -- Shadow
  shadowEnabled = true,
  shadowRange = 15,
  shadowRenderPower = 4,
  shadowColour = 'rgba(' .. scheme.inversePrimary .. '10)',

  -- Gaps
  workspaceGaps = 20,
  windowGapsIn = 5,
  windowGapsOut = 10,
  singleWindowGapsOut = 20,

  -- Window styling
  windowOpacity = 0.95,
  windowRounding = 15,
  windowBorderSize = 1,
  activeWindowBorderColour = 'rgba(' .. scheme.primary .. 'e6)',
  inactiveWindowBorderColour = 'rgba(' .. scheme.onSurfaceVariant .. '11)',

  -- Misc
  volumeStep = 10,
  volumeMax = 100,
  cursorTheme = 'sweet-cursors',
  cursorSize = 24,
  sleepGestureCmd = 'systemctl suspend-then-hibernate',

  ------------------
  ---- KEYBINDS ----
  ------------------

  -- Modifier only, the actual binds will be mod + 0-9. These should be strings and not arrays.
  kbGoToWs = mainMod,
  kbGoToWsGroup = ctrlMod,
  kbMoveWinToWs = mod .. 'ALT',
  kbMoveWinToWsGroup = ctrlMod .. ' + ALT',

  -- All the following binds can be either an array of binds to bind multiple keys, or a single string.

  -- Workspaces
  kbMoveWinToWsSpecial = { mod .. 'ALT + S', ctrlMod .. ' + SHIFT + Up' },
  kbMoveWinFromWsSpecial = ctrlMod .. ' + SHIFT + Down',
  kbMoveWinToWsNext = { mod .. 'ALT + mouse_down', mod .. 'ALT + Page_Down', ctrlMod .. ' + SHIFT + Right' },
  kbMoveWinToWsPrev = { mod .. 'ALT + mouse_up', mod .. 'ALT + Page_Up', ctrlMod .. ' + SHIFT + Left' },
  kbNextWs = { mod .. 'mouse_down', ctrlMod .. ' + Right', mod .. 'Page_Down' },
  kbPrevWs = { mod .. 'mouse_up', ctrlMod .. ' + Left', mod .. 'Page_Up' },
  kbNextWsGroup = ctrlMod .. ' + mouse_down',
  kbPrevWsGroup = ctrlMod .. ' + mouse_up',

  -- Window Group
  kbWindowCycleNext = 'ALT + TAB',
  kbWindowCyclePrev = 'SHIFT + ALT + TAB',
  kbWindowGroupCycleNext = 'CTRL + ALT + TAB',
  kbWindowGroupCyclePrev = 'CTRL + SHIFT + ALT + TAB',
  kbUngroup = mod .. 'U',
  kbToggleGroup = mod .. 'Comma',
  kbGroupLockActive = mod .. 'SHIFT + Comma',

  -- Window Actions
  kbWindowDecreaseWidth = { mod .. 'Minus', mod .. 'ALT + Left' },
  kbWindowIncreaseWidth = { mod .. 'Equal', mod .. 'ALT + Right' },
  kbWindowDecreaseHeight = { mod .. 'SHIFT + Minus', mod .. 'ALT + Up' },
  kbWindowIncreaseHeight = { mod .. 'SHIFT + Equal', mod .. 'ALT + Down' },

  kbMoveWindow = mod .. 'Z',
  kbResizeWindow = mod .. 'X',
  kbCenterWindow = ctrlMod .. ' + Backslash',
  kbNormalizeWindow = ctrlMod .. ' + ALT + Backslash',
  kbWindowPip = mod .. 'ALT + Backslash',
  kbPinWindow = mod .. 'P',
  kbWindowFullscreen = mod .. 'F',
  kbWindowBorderedFullscreen = mod .. 'ALT + F',
  kbToggleWindowFloating = mod .. 'ALT + Space',
  kbCloseWindow = mod .. 'Q',

  -- Special workspaces toggles
  kbSpecialWs = mod .. 'S',
  kbSystemMonitorWs = 'CTRL + SHIFT + Escape',
  kbMusicWs = mod .. 'M',
  kbCommunicationWs = mod .. 'D',
  kbTodoWs = mod .. 'R',

  -- Apps
  kbTerminal = mod .. 'T',
  kbBrowser = mod .. 'W',
  kbEditor = mod .. 'C',
  kbFileExplorer = mod .. 'E',
  kbAudioSettings = 'CTRL + ALT + V',

  -- Utilities
  kbScreenshot = 'Print',
  kbScreenshotFreeze = mod .. 'SHIFT + S',
  kbScreenshotRegion = mod .. 'SHIFT + ALT + S',
  kbRecord = 'CTRL + ALT + R',
  kbRecordSound = mod .. 'ALT + R',
  kbRecordRegion = mod .. 'SHIFT + ALT + R',
  kbColorPicker = mod .. 'SHIFT + C',

  -- Media
  kbMediaToggle = ctrlMod .. ' + Space',
  kbMediaNext = ctrlMod .. ' + Equal',
  kbMediaPrev = ctrlMod .. ' + Minus',
  kbMediaStop = ctrlMod .. ' + Backspace',
  kbVolumeMute = mod .. 'SHIFT + M',

  -- Misc
  kbLauncher = '',
  kbSession = modOnly,
  kbShowSidebar = mod .. 'N',
  kbClearNotifs = 'CTRL + ALT + C',
  kbShowPanels = mod .. 'K',
  kbLock = mod .. 'L',
  kbRestoreLock = mod .. 'ALT + L',
  kbSleep = mod .. 'SHIFT + L',

  -- Clipboard and emoji picker
  kbClipboard = mod .. 'V',
  kbClipboardDel = mod .. 'ALT + V',
  kbClipboardPasteLatest = 'CTRL + SHIFT + ALT + V',
  kbEmoji = mod .. 'Period',
}
