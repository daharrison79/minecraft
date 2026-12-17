# Royal City - Horse Appraisal
# Identifies the horse inside the appraisal stall

execute as @e[type=minecraft:horse,x=0,y=64,z=0,dx=2,dy=2,dz=3,limit=1,sort=nearest] at @s run function royalcity:appraise_selected