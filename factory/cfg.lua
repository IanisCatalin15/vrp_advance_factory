
local cfg = {}

-- ──────────────────────────────────────────────────────────────────────────────
-- 1) FACTORIES: one entry per “factory tab” (cars / helis / planes)
-- ──────────────────────────────────────────────────────────────────────────────
cfg.factories = {
  {
    id          = 1,
    name        = "Car Factory",
    price       = 6000,
    location    = { x = -64.75,   y = -801.17, z = 44.23 },
    order_position = { x = 1229.08, y = -3207.97, z = 6.03 }
  },
  {
    id          = 2,
    name        = "Heli Factory",
    price       = 12000,
    location    = { x = 449.62,   y = -981.18, z =  43.69 },
    order_position   = { x = 1229.08,  y = -3207.97, z =  6.03 }
  },
  {
    id          = 3,
    name        = "Plane Factory",
    price       = 20000,
    location    = { x = -2450.00, y = 3200.00, z = 32.81 },
    order_position = { x = -2450.00, y = 3200.00, z = 32.81 }
  }
}

cfg.vehicles = {
  -- Car Factory (id = 1)
  {
    hash                   = "adder",
    name                   = "Adder",
    price                  = 1000,
    factory_id             = 1,
    days                   = 0,    -- build time: 0d 2h 30m
    hours                  = 2,
    min                    = 30,
    skills_required        = { engine = 1, transmission = 0, luxury = 0 },
    items_required         = {
      { name = "metal",   qty = 20 },
      { name = "circuit", qty =  5 }
    },
    machine_level_required = 1
  },

  {
    hash                   = "zentorno",
    name                   = "Zentorno",
    price                  = 1200,
    factory_id             = 1,
    days                   = 0,    -- build time: 1h
    hours                  = 1,
    min                    = 0,
    skills_required        = { engine = 2, transmission = 1, body = 0 },
    items_required         = {
      { name = "metal",   qty = 30 },
      { name = "circuit", qty = 10 },
      { name = "glass",   qty =  5 }
    },
    machine_level_required = 2
  },

  -- Heli Factory (id = 2)
  {
    hash                   = "maverick",
    name                   = "Maverick",
    price                  = 8000,
    factory_id             = 2,
    days                   = 0,
    hours                  = 6,
    min                    = 0,
    skills_required        = { engine = 3, transmission = 0, body = 1 },
    items_required         = {
      { name = "metal",   qty = 50 },
      { name = "rotor",   qty =  2 },
      { name = "circuit", qty = 15 }
    },
    machine_level_required = 3
  },

  -- Plane Factory (id = 3)
  {
    hash                   = "titan",
    name                   = "Titan",
    price                  = 15000,
    factory_id             = 3,
    days                   = 0,
    hours                  = 12,
    min                    = 0,
    skills_required        = { engine = 4, transmission = 0, body = 2 },
    items_required         = {
      { name = "metal",   qty = 80 },
      { name = "circuit", qty = 20 },
      { name = "glass",   qty = 10 },
      { name = "composite", qty = 5 }
    },
    machine_level_required = 4
  },
}

-- ──────────────────────────────────────────────────────────────────────────────
-- 3) MACHINE UPGRADES: per-factory costs + max level
-- ──────────────────────────────────────────────────────────────────────────────
cfg.machine_upgrades = {
  max_level = 5,
  cost = {
    [1] = { 1000, 2000, 3000, 4000, 5000 },  -- Car factory: levels 1→5
    [2] = { 5000, 7000, 9000,11000,13000 },  -- Heli factory
    [3] = {10000,12000,14000,16000,18000 }   -- Plane factory
  },
  -- each level shaves 10% off build time
  time_reduction_per_level = 0.10
}


cfg.upgrades = {
    body = { 
        {up_lvl = 1, type = "Sedan", price = 5000}, 
        {up_lvl = 2, type = "SUV", price = 7000},
        {up_lvl = 3, type = "Coupe", price = 6000}
    },
    engine = { 
        {up_lvl = 1, type = "V2", price = 7000}, 
        {up_lvl = 2, type = "V3", price = 6000},
        {up_lvl = 3, type = "V4", price = 7500},
        {up_lvl = 4, type = "V6", price = 8500},
        {up_lvl = 5, type = "V8", price = 8500},
        {up_lvl = 6, type = "V10", price = 8500},
        {up_lvl = 7, type = "V12", price = 8500},
        {up_lvl = 8, type = "W16", price = 8500}
    },
    transmission = { 
        {up_lvl = 1, type = "FWD", price = 5000}, 
        {up_lvl = 2, type = "RWD", price = 7000},
        {up_lvl = 3, type = "AWD", price = 6000}
    }
}

return cfg