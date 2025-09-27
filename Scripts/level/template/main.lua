u_execDependencyScript("library_march31osextbase", "march31os_ext_base", "march31onne", "utils.lua")
u_execDependencyScript("library_march31osextbase", "march31os_ext_base", "march31onne", "common.lua")
u_execDependencyScript("library_polywall", "polywall", "syyrion", "master.lua")
u_execDependencyScript("library_slider", "slider", "syyrion", "master.lua")

u_execScript("util/common_functions.lua")
u_execScript("util/dist_common_recr.lua")
u_execScript("pattern/zirfactomus_pattern_sets.lua")

level = {
    pulse_bpm = 128,
    rot = {
		cur = 0,
		dir = 1,
		mult = 1,
	},
}

events = {
	name = {
		var = 0,
	},
}

function onInput(mFrameTime, mMovement, mFocus, mSwap)
end

function onUpdate(mFrameTime)
	if hasLeveled() then
	end

	if pulseActive() then
	end

	if pulseDetected() then
		s_setBGColorOffset((s_getBGColorOffset() + 1) % 2)
	end

	doLevelUps(32)
	setSyncedPulse(level.pulse_bpm, -1, 0.1)
	pulseDetector(1)
	zirfSyncFixUpdater(4, 0)
end

function onInit()
    l_setSpeedMult(0.65)
    l_setSpeedInc(0.15)

    l_setRotationSpeed(0.04)
    l_setRotationSpeedMax(0.4)
    l_setRotationSpeedInc(0.04)

    l_setDelayMult(1.65)
    l_setDelayInc(0.0)
    l_setFastSpin(0.0)

    l_setSides(6)
    l_setSidesMin(6)
    l_setSidesMax(6)

    l_setPulseMin(70)
    l_setPulseMax(140)
    l_setPulseSpeed(1)
    l_setPulseSpeedR(5)
	
	l_setRadiusMin(60)

    l_setIncEnabled(false) l_setIncTime(math.huge)

	p_setGlobalSyncedPatternSettings(128, 1, -20, 4, 4, true)
end

function onUnload()
end

function onLoad()
	addBasicKey()
end

function onStep()
    addBasicPattern(keys[index])
    index = index + 1

    if index - 1 == #keys then
        index = 1
        shuffle(keys)
    end
	
	zirfWait(999)
end

function onIncrement()
end

function onPreDeath()
end

function onDeath()
end

--[[
    * OVERRIDEN UTILS
]]

function p_updateGlobalSyncedPatterns()
    t_eval([[l_setWallSpawnDistance(]] .. 100 + 1100 * u_getSpeedMultDM() * 1 * convertBPMtoSeconds(GLOBAL_TEMPO * GLOBAL_TEMPO_DM_STATE) * GLOBAL_SPAWN_DISTANCE_MULT * GLOBAL_TIME_SIGNATURE + GLOBAL_SPAWN_DISTANCE_ADD .. [[)]])
end