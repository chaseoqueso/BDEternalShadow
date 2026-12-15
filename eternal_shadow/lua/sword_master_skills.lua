-- Flara Sword
local FLARa_SWORD = 74

local burn_chance_50 = db.effect:Add{
  key = "burn_chance_50",
  type = EFFECT_TYPE_BUFF_OR_DEBUFF,
  state = EFFECT_STATE_BURNING,
  value = 14,
  rate = 50,
  duration = 180,
  attributes = { ATTRIBUTE_FIRE }
}

db.skill:Add{
  id = FLARa_SWORD,
  description = "Add Fire to your attack. Has a chance to inflict Burn.",
  effects = { 
    1148, 
    1112,
    burn_chance_50
  }
}

-- Flarus Sword
local FLARUS_SWORD = 75

local burn_chance_100 = db.effect:Add{
  key = "burn_chance_100",
  type = EFFECT_TYPE_BUFF_OR_DEBUFF,
  state = EFFECT_STATE_BURNING,
  value = 14,
  duration = 180,
  attributes = { ATTRIBUTE_FIRE }
}

db.skill:Add{
  id = FLARUS_SWORD,
  description = "Add Fire to your attack. Inflicts Burn.",
  effects = { 
    1148, 
    1112,
    burn_chance_100
  }
}

-- Winda Sword
local WINDA_SWORD = 77

local para_chance_50 = db.effect:Add{
  key = "para_chance_50",
  type = EFFECT_TYPE_STATUS_AILMENT,
  status = EFFECT_STATUS_PARALYZE,
  duration = 240,
  rate = 50,
  attributes = { ATTRIBUTE_WIND },
}

db.skill:Add{
  id = WINDA_SWORD,
  description = "Add Wind to your attack. Has a chance to inflict Paralyze.",
  effects = { 1052, 1134, para_chance_50 },
}

-- Windus Sword
local WINDUS_SWORD = 78
local PARALYZE = 1071

db.skill:Add{
  id = WINDUS_SWORD,
  description = "Add Wind to your attack. Inflicts Paralyze and has a chance to inflict Dizzy.",
  effects = { 1052, 1135, 2520, PARALYZE },
}

-- Watera Sword doesn't need to be changed

-- Waterus Sword
local WATERUS_SWORD = 81
local SLOW = 1061

db.skill:Add{
  id = WATERUS_SWORD,
  description = "Add Water to your attack. Inflicts Slow and has a chance to inflict Sleep.",
  effects = { 1051, 1138, 2518, SLOW },
}

-- Can't do ground swords without Stagger

-- Shina Sword
local SHINA_SWORD = 86

local deflect_chance_50 = db.effect:Add{
  key = "deflect_chance_50",
  type = EFFECT_TYPE_BUFF_OR_DEBUFF,
  state = EFFECT_STATE_ACCURACY,
  duration = 240,
  rate = 50,
  attributes = { ATTRIBUTE_LIGHT },
}

db.skill:Add{
  id = SHINA_SWORD,
  description = "Add Light to your attack. Has a chance to reduce Accuracy.",
  effects = { 1055, 1143, deflect_chance_50 },
}

-- Erase Sword
local ERASE_SWORD = 87
local DEFLECT = 1073

db.skill:Add{
  id = ERASE_SWORD,
  description = "Add Erase to your attack and reduce Accuracy.",
  effects = { 1056, 1056, DEFLECT },  -- Adding 1056 twice allows Erase to be a damage buff as well, considering it's a 25MP spell
}

-- Can't do shadow swords without Bleed