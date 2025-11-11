config = {}

config.jobGarages = {
    Politi = {
        jobsAllowed = {"police.pc"}, -- Hvilket persmission der kan åbne menuen
        menu = vector3(460.00686645508,-986.72161865234,25.699829101562),       -- Åbn menu her
        spawn = vector4(458.95980834961,-994.19268798828,25.699817657471, 20.0), -- Spawn bil her
        park = vector4(446.83242797852,-986.10809326172,25.699789047241, 90.0),       -- Parkér bil her   
        vehicles = {
            {model = "polstreiter", label = "Marked Streiter"},
            {model = "polargento", label = "Marked Argento"},
            {model = "polraiden", label = "Marked Raiden"}
        }
    },
    taxi = {
        jobsAllowed = {"taxi.paycheck"}, -- Hvilket persmission der kan åbne menuen
        menu = vector3(899.33129882812,-172.23468017578,74.037406921387), -- Åbn menu her
        spawn = vector4(899.55255126953,-180.83937072754,73.453338623047, 50.0), -- Spawn bil her
        park = vector4(899.55255126953,-180.83937072754,73.453338623047, 50.0),  -- Parkér bil her
        vehicles = {
            {model = "taxi", label = "Taxi"},
            {model = "REBLA", label = "Taxi 2"}
        }
    }
}