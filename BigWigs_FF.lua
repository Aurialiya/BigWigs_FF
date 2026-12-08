-- BigWigs_FF: Final Fantasy victory fanfares for BigWigs.
-- Registers the sounds with LibSharedMedia-3.0 (embedded in BigWigs), so they
-- appear in BigWigs > Victory > Victory sound, and in any other LSM sound list.

local media = LibStub and LibStub("LibSharedMedia-3.0", true)
if not media then return end -- BigWigs (and its LibSharedMedia) missing

local SOUND = media.MediaType and media.MediaType.SOUND or "sound"
local PATH = "Interface\\AddOns\\BigWigs_FF\\sound\\"

-- Names are kept identical to 0.0.1 so saved BigWigs profiles keep their choice.
local sounds = {
	{ "FF - Final Fantasy", "ff1.ogg" },
	{ "FF - Final Fantasy II", "ff2.ogg" },
	{ "FF - Final Fantasy III", "ff3.ogg" },
	{ "FF - Final Fantasy IV", "ff4.ogg" },
	{ "FF - Final Fantasy V", "ff5.ogg" },
	{ "FF - Final Fantasy VI", "ff6.ogg" },
	{ "FF - Final Fantasy VIII", "ff8.ogg" },
	{ "FF - Final Fantasy IX", "ff9.ogg" },
	{ "FF - Final Fantasy X", "ff10.ogg" },
	{ "FF - Final Fantasy XIV ARR", "ff14.ogg" },
}

for i = 1, #sounds do
	media:Register(SOUND, sounds[i][1], PATH .. sounds[i][2])
end
