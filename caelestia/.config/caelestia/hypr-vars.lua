local mainMod = "SUPER"
local mod = mainMod .. " + "
local gap = 10

return {
	mainMod = mainMod,
	workspaceKeys = "1234567890", -- Key order within each workspace group
	resizeStep = 10,
	cursorTheme = "BreezeX-Black",
	cursorSize = 28,
	terminal = "kitty",
	browser = "zen-browser",

	-- Adjacent windows each contribute half the gap.
	workspaceGaps = gap,
	windowGapsIn = gap / 2,
	windowGapsOut = gap,
	singleWindowGapsOut = gap,

	-- Restore the pre-Caelestia application shortcuts while keeping the
	-- commands supplied by Caelestia's variables.lua.
	kbSession = mod .. "SHIFT + Escape",
	kbTerminal = mod .. "RETURN",
	kbBrowser = mod .. "B",

	-- Restore the pre-Caelestia window shortcuts.
	kbToggleWindowFloating = mod .. "T",
	kbCloseWindow = mod .. "SHIFT + Q",

	-- Free the old focus keys from Caelestia's default actions.
	kbLock = "",
	kbSleep = "",
	kbShowPanels = "",
	kbSpecialWs = "",
	kbClipboard = "",
	kbEmoji = mod .. "PERIOD",
	kbScreenshotFreeze = "",
	kbScreenshot = "",
	kbScreenshotRegion = "",
}
