-- Nullgate's Mage Intellect: tests for the buff data and the assignment engine.
-- Run from the repository root:  lua tests/run.lua   (Lua 5.1 or newer)

local source = debug.getinfo(1, "S").source or ""
local script = source:match("^@(.*)$") or "tests/run.lua"
local scriptDir = script:match("^(.*)[/\\][^/\\]*$") or "."
local root = (scriptDir:match("^(.*)[/\\][^/\\]*$") or ".") .. "/NullgatesMageIntellect-Forever/"

local ns = {}
local function Load(file) assert(loadfile(root .. file), "cannot load " .. file)("NullgatesMageIntellect-Forever", ns) end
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
EQ(#ns.BUFFS, 3, "Arcane Intellect, Amplify Magic and Dampen Magic")
EQ(E.Buff("intellect").single[1][3], 3600, "Arcane Intellect lasts an hour in Forever")
EQ(E.Buff("intellect").greater[1][1] == 23028 and E.Buff("intellect").greater[1][4] == 17020, true, "Arcane Brilliance uses Arcane Powder")
EQ(E.Buff("amplify").single[1][3], 600, "Amplify Magic lasts 10 minutes")
EQ(#E.Buff("dampen").greater, 0, "Dampen Magic has no group version")
EQ(ns.ARMORS[1].key .. "," .. ns.ARMORS[2].key .. "," .. ns.ARMORS[3].key, "mage,ice,frost", "armors best first: Mage, Ice, Frost")
EQ(ns.ARMORS[1].ranks[1][3], 1800, "armors last 30 minutes")

-- --- Ranks and levels ---------------------------------------------------------------------
local all = function() return true end
EQ(E.Rank(E.Buff("intellect").single, 20, all)[1], 1461, "a level 20 target gets Arcane Intellect rank 3 (learned at 28)")
EQ(E.MinLevel("intellect"), 1, "Arcane Intellect reaches any level")
EQ(E.MinLevel("intellect", true), 46, "Arcane Brilliance (learned at 56) needs level 46")
EQ(E.MinLevel("amplify"), 8, "Amplify Magic (learned at 18) needs level 8")
EQ(E.CanReceive("amplify", 7), false, "a level 7 player can't get Amplify Magic")

-- --- Sharing the work -----------------------------------------------------------------------
local ALL = Set("intellect", "amplify", "dampen")
local a = { name = "Arcanist", known = ALL, enabled = Set("intellect") }
local b = { name = "Blizzard", known = ALL, enabled = Set("intellect") }
local plan = E.Assign({ a }, { "party" })
EQ(Join(plan.Arcanist.party), "intellect", "one mage: Arcane Intellect (Amplify and Dampen are off)")
plan = E.Assign({ b, a }, { "G1", "G2", "G3" })
EQ(Join(plan.Arcanist.G1) .. Join(plan.Arcanist.G3) .. "|" .. Join(plan.Blizzard.G2), "intellectintellect|intellect", "a raid: groups alternate between the mages")
plan = E.Assign({ { name = "Solo", known = Set("intellect"), enabled = Set("intellect", "dampen") } }, { "party" })
EQ(Join(plan.Solo.party), "intellect", "a buff you don't know isn't planned for you")

-- --- Messages -----------------------------------------------------------------------------------
local hello = E.EncodeHello({ known = ALL, enabled = Set("intellect") })
EQ(hello, "H;k=amplify,dampen,intellect;e=intellect", "a hello lists known and switched-on buffs")
local back = E.DecodeHello(hello)
EQ(back.known.dampen and back.enabled.intellect and not back.enabled.amplify, true, "and decodes back")

print(string.format("%d checks, %d failure(s)", checks, failures))
if failures > 0 then os.exit(1) end
