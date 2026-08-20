schedule clear fzsd:module/interactor/loop

scoreboard objectives remove fzsd.module.interactor.trigger
scoreboard objectives remove fzsd.module.interactor.sneak_state
scoreboard objectives remove fzsd.module.interactor.sneak_time
scoreboard objectives remove fzsd.module.interactor.sneak_last
schedule clear fzsd:module/interactor/headup_sneak_tick
tag @a remove fzsd.interactor.headup_sneak
tag @a remove fzsd.interactor.sneak_initialized

## 标记为已卸载
data modify storage fzsd:install fzsd.module.interactor set value 0b

## 日志
execute if score fzsd.logger.level fzsd.variable.integer matches ..500 run tellraw @a [{"nbt": "fzsd.level.info", "interpret": true, "storage": "fzsd:logger"}, {"text": "已卸载组件：配置"}]
