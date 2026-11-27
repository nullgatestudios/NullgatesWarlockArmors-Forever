-- Nullgate's Warlock Armors: tests for the buff data and the assignment engine.
-- Run from the repository root:  lua tests/run.lua   (Lua 5.1 or newer)

local source = debug.getinfo(1, "S").source or ""
local script = source:match("^@(.*)$") or "tests/run.lua"
local scriptDir = script:match("^(.*)[/\\][^/\\]*$") or "."
local root = (scriptDir:match("^(.*)[/\\][^/\\]*$") or ".") .. "/NullgatesWarlockArmors-Forever/"

local ns = {}
local function Load(file) assert(loadfile(root .. file), "cannot load " .. file)("NullgatesWarlockArmors-Forever", ns) end
Load("Data/Buffs.lua")
Load("Engine.lua")
local E = ns.Engine

local checks, failures = 0, 0
local function EQ(got, want, name)
    checks = checks + 1
    if got ~= want then
        failures = failures + 1
        print(string.format("FAIL %s: expected %s, got %s", name, tostring(want), tostring(got)))
    end
end
local function Set(...) local s = {}; for _, v in ipairs({ ... }) do s[v] = true end; return s end
local function Join(list) return table.concat(list or {}, ",") end

-- --- The data: Forever -------------------------------------------------------------------
EQ(type(ns.BUFF_DATA_BUILD), "string", "the data names its client build")
EQ(#ns.BUFFS, 2, "Unending Breath and Detect Invisibility")
EQ(E.Buff("breath").single[1][3], 600, "Unending Breath lasts 10 minutes")
EQ(#E.Buff("invisibility").single, 3, "three ranks of Detect Invisibility")
EQ(ns.ARMORS[1].key .. "," .. ns.ARMORS[2].key .. "," .. ns.ARMORS[3].key, "fel,demon,skin", "armors best first: Fel Armor (new in Forever), Demon Armor, Demon Skin")
EQ(ns.ARMORS[1].ranks[1][1], 403619, "Fel Armor's spell")
EQ(ns.ARMORS[2].ranks[1][3], 1800, "armors last 30 minutes")

-- --- Ranks and levels ---------------------------------------------------------------------
local all = function() return true end
EQ(E.Rank(E.Buff("invisibility").single, 30, all)[1], 2970, "a level 30 target gets Detect Invisibility rank 2 (learned at 38)")
EQ(E.MinLevel("breath"), 6, "Unending Breath (learned at 16) needs level 6")
EQ(E.MinLevel("invisibility"), 16, "Detect Invisibility (learned at 26) needs level 16")
EQ(E.CanReceive("invisibility", 15), false, "a level 15 player can't get Detect Invisibility")
EQ(E.CanReceive("breath", 15), true, "but can get Unending Breath")
local key = E.MostUrgent({ "breath", "invisibility" }, { breath = 300 }, 15)
EQ(key, "breath", "a level 15 player: Detect Invisibility is skipped even though it's missing")

-- --- Sharing the work -----------------------------------------------------------------------
local BOTH = Set("breath", "invisibility")
local a = { name = "Ashes", known = BOTH, enabled = BOTH }
local b = { name = "Brimstone", known = BOTH, enabled = BOTH }
local plan = E.Assign({ a }, { "party" })
EQ(Join(plan.Ashes.party), "breath,invisibility", "one warlock: both buffs")
plan = E.Assign({ b, a }, { "party" })
EQ(Join(plan.Ashes.party) .. "|" .. Join(plan.Brimstone.party), "breath|invisibility", "two warlocks: one buff each, the same whatever the order")
plan = E.Assign({ a, b }, { "G1", "G2" })
EQ(Join(plan.Ashes.G1) .. "|" .. Join(plan.Ashes.G2), "breath|invisibility", "a raid: the work rotates across groups")
EQ(Join(plan.Brimstone.G1) .. "|" .. Join(plan.Brimstone.G2), "invisibility|breath", "and the other warlock takes the rest")

-- --- Messages -----------------------------------------------------------------------------------
local hello = E.EncodeHello({ known = BOTH, enabled = Set("breath") })
EQ(hello, "H;k=breath,invisibility;e=breath", "a hello lists known and switched-on buffs")
local back = E.DecodeHello(hello)
EQ(back.known.invisibility and back.enabled.breath and not back.enabled.invisibility, true, "and decodes back")

print(string.format("%d checks, %d failure(s)", checks, failures))
if failures > 0 then os.exit(1) end
