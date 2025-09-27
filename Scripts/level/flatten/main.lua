u_execDependencyScript("library_march31osextbase", "march31os_ext_base", "march31onne", "utils.lua")
u_execDependencyScript("library_march31osextbase", "march31os_ext_base", "march31onne", "common.lua")
u_execDependencyScript("library_polywall", "polywall", "syyrion", "master.lua")
u_execDependencyScript("library_slider", "slider", "syyrion", "master.lua")

u_execScript("util/common_functions.lua")
u_execScript("util/dist_common_recr.lua")
u_execScript("pattern/zirfactomus_patterns.lua")
u_execScript("pattern/zirfactomus_pattern_sets.lua")
u_execScript("pattern/singularity_pattern_sets.lua")

level = {
    pulse_bpm = 134,
    rot = {
		cur = 0,
		dir = 1,
		mult = 1,
	},
}

events = {
	flatten = {
		skew_value = 0,
		skew_dir = -1,
		skew_spd = 1,
	},
}

function onInput(mFrameTime, mMovement, mFocus, mSwap)
	enableSwap(mFrameTime, mMovement, mFocus, mSwap)	
end

function onUpdate(mFrameTime)
	if hasLeveled() then
	end

	if pulseActive() then
	end

	if pulseDetected() then
		events.flatten.skew_dir = -events.flatten.skew_dir
	end

	if getPhase() == 0 then
		setSyncedPulse(134 / 8, -1, 0.25)
	elseif getPhase() == 1 or getPhase() == 4 then
		setSyncedPulse(134 / 2, -1, 0.1)
	elseif getPhase() == 2 then
		setSyncedPulse(134, 1, 0.1)
	elseif getPhase() == 3 then
		setSyncedPulse(134 / 4, -1, 0.1)
	end
	doLevelUps(32, 0.75, 0.05, 0)
	l_setRadiusMin(80 - (l_getPulse() / 4))
	pulseDetector(2)
	zirfSyncFixUpdater(4, 0)
	
	events.flatten.skew_value = events.flatten.skew_value + (0.01 * events.flatten.skew_spd * events.flatten.skew_dir) * mFrameTime
	s_set3dSkew(events.flatten.skew_value)
end

function onInit()
    l_setSpeedMult(2)
    l_setSpeedInc(0)

    l_setRotationSpeed(0)
    l_setRotationSpeedMax(666666)
    l_setRotationSpeedInc(0)

    l_setDelayMult(1)
    l_setDelayInc(0)
    l_setFastSpin(0)

    l_setSides(4)
    l_setSidesMin(4)
    l_setSidesMax(4)

    l_setPulseMin(70)
    l_setPulseMax(270)
    l_setPulseSpeed(0.8 * 1.25)
    l_setPulseSpeedR(10 * 1.25)
	
    l_setRadiusMin(60)

    l_setIncEnabled(false) l_setIncTime(math.huge)

	p_setGlobalSyncedPatternSettings(134, 1, -20, 4, 4, true)
end

function onUnload()
end

function onLoad()
	local function w(beat) e_waitUntilS(getBPM(134) * beat) end
    local e = e_eval;

	addSquareKey()
	p_setSyncedPatternRepairUpdaterTimerOffset(0)
	--u_setManualIncrementDurationOffset(getBPM(level.pulse_bpm) * (32 * 2) + (16 * 2))

	w(32 + 32);e([[
	setPhase(1)
    l_setPulseMin(70)
    l_setPulseMax(140)
    l_setPulseSpeed(1)
    l_setPulseSpeedR(10)
	]])
	w(32 + 32 + 16);e([[
	setPhase(2)
    l_setPulseMin(70)
    l_setPulseMax(110)
    l_setPulseSpeed(4)
    l_setPulseSpeedR(1.5)
	]])
	w(32 + 32 + 28);e([[
	setPhase(3)
    l_setPulseMin(70)
    l_setPulseMax(110)
    l_setPulseSpeed(1)
    l_setPulseSpeedR(5)
	l_setRotationSpeed(l_getRotationSpeed() / 4)
	]])
	w(32 + 32 + 32);e([[
	setPhase(4)
    l_setPulseMin(70)
    l_setPulseMax(140)
    l_setPulseSpeed(1.1)
    l_setPulseSpeedR(5)
	a_setMusic("[FlattenVDrop1] NURKO, Cruel Youth - Too Long")
	events.flatten.skew_spd = 5
	levelUp(1, 0.75, 0)
	]])
end

function onStep()
    addSquarePattern(keys[index])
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