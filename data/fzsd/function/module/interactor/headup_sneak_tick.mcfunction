# Initialize new players without treating their accumulated sneak time as a fresh crouch.
execute unless entity @s[tag=fzsd.interactor.sneak_initialized] run scoreboard players operation @s fzsd.module.interactor.sneak_last = @s fzsd.module.interactor.sneak_time
execute unless entity @s[tag=fzsd.interactor.sneak_initialized] run scoreboard players set @s fzsd.module.interactor.sneak_state 0
tag @s add fzsd.interactor.sneak_initialized
# A change in sneak_time is a real Shift press. Trigger only on the first such tick while looking up.
execute if data storage fzsd:install fzsd.module{interactor:1b} unless score @s fzsd.module.interactor.sneak_time = @s fzsd.module.interactor.sneak_last if score @s fzsd.module.interactor.sneak_state matches 0 if entity @s[x_rotation=-90..-80,tag=!fzsd.ignore_interactor_headup_sneak] run function #fzsd:module/interactor/event/on_start_interact
execute unless score @s fzsd.module.interactor.sneak_time = @s fzsd.module.interactor.sneak_last if score @s fzsd.module.interactor.sneak_state matches 0 if entity @s[x_rotation=-90..-80,tag=!fzsd.ignore_interactor_headup_sneak] run scoreboard players set @s fzsd.module.interactor.sneak_state 1
execute unless score @s fzsd.module.interactor.sneak_time = @s fzsd.module.interactor.sneak_last if score @s fzsd.module.interactor.sneak_state matches 0 unless entity @s[x_rotation=-90..-80,tag=!fzsd.ignore_interactor_headup_sneak] run scoreboard players set @s fzsd.module.interactor.sneak_state 2
# Once sneak_time stops changing, Shift has been released and the next press can trigger again.
execute if score @s fzsd.module.interactor.sneak_time = @s fzsd.module.interactor.sneak_last run scoreboard players set @s fzsd.module.interactor.sneak_state 0
scoreboard players operation @s fzsd.module.interactor.sneak_last = @s fzsd.module.interactor.sneak_time
