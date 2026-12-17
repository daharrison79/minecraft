# Royal City - Horse Appraisal Calculations
# @s refers to the horse selected by horse_appraisal.mcfunction

# Read actual horse attributes

execute store result score @s horseHealth run attribute @s minecraft:max_health base get 100
execute store result score @s horseSpeed run attribute @s minecraft:movement_speed base get 10000
execute store result score @s horseJump run attribute @s minecraft:jump_strength base get 1000

# Calculate health score (0-100)

scoreboard players operation @s horseHealthPts = @s horseHealth
scoreboard players remove @s horseHealthPts 1500
scoreboard players operation @s horseHealthPts /= #15 horseRating

# Calculate speed score (0-100)

scoreboard players operation @s horseSpeedPts = @s horseSpeed
scoreboard players remove @s horseSpeedPts 1125
scoreboard players operation @s horseSpeedPts *= #2 horseRating
scoreboard players operation @s horseSpeedPts /= #45 horseRating

# Calculate jump score (0-100)

scoreboard players operation @s horseJumpPts = @s horseJump
scoreboard players remove @s horseJumpPts 400
scoreboard players operation @s horseJumpPts /= #6 horseRating

# Calculate overall rating (0-300)

scoreboard players operation @s horseRating = @s horseHealthPts
scoreboard players operation @s horseRating += @s horseSpeedPts
scoreboard players operation @s horseRating += @s horseJumpPts

tellraw @p[distance=..10] [{"text":"\n===== ROYAL STABLES =====\n","color":"gold","bold":true},{"text":"HORSE APPRAISAL\n\n","color":"yellow"},{"text":"Health: ","color":"green"},{"score":{"name":"@s","objective":"horseHealth"}},{"text":" / 100 = HP\n","color":"gray"},{"text":"Speed: ","color":"aqua"},{"score":{"name":"@s","objective":"horseSpeed"}},{"text":" / 10000\n","color":"gray"},{"text":"Jump Strength: ","color":"yellow"},{"score":{"name":"@s","objective":"horseJump"}},{"text":" / 1000\n","color":"gray"},{"text":"Overall Score: ","color":"gold"},{"score":{"name":"@s","objective":"horseRating"}},{"text":" / 300","color":"gray"}]

# Horse Appraisal Classifications

# Common: 0-149
execute if score @s horseRating matches 0..149 run tellraw @p[distance=..10] {"text":"CLASSIFICATION: COMMON","color":"gray","bold":true}

# Fine Steed: 150-209
execute if score @s horseRating matches 150..209 run tellraw @p[distance=..10] {"text":"CLASSIFICATION: FINE STEED","color":"white","bold":true}

# Thoroughbred: 210-269
execute if score @s horseRating matches 210..269 run tellraw @p[distance=..10] {"text":"CLASSIFICATION: THOROUGHBRED","color":"gold","bold":true}

# Royal Mount: 270-300
execute if score @s horseRating matches 270..300 run tellraw @p[distance=..10] {"text":"CLASSIFICATION: ROYAL MOUNT","color":"light_purple","bold":true}