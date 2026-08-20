# FZ Survival Datapack 3.3 for Minecraft 26.1.2

这是 FZ Survival Datapack 3.3 面向 Minecraft 26.1.2 的适配构建。
本项目以 Harvey_Husky 发布的 FZ Survival Datapack 为原作基础，并参考工作目录中的 26.2 移植构建完成版本兼容调整。

## 功能

- 交互器：通过 `/trigger fzsd.module.interactor.trigger` 打开面板。
- 快捷打开：抬头后按下 Shift 蹲下时触发一次，不会因单独抬头或持续按键重复显示。
- 计分板：活跃时间、飞行距离、受伤、死亡、挖掘、钓鱼、击杀、放置和交易统计。
- 位置查询：获取当前位置、上次死亡点、上次下界传送门和上次出生点。
- 幻翼提醒：根据当天时间进行提醒。
- 扫地机：清理掉落物，保留矿车、船和竹筏等白名单物品，并支持定时清理。
- 可选模块：血量显示、进服消息、位置辅助等模块可独立安装或卸载。
- 可选 Carpet 脚本：`scripts/fzsd_score.sc` 提供计分板维护工具。

## 兼容性

- Minecraft Java Edition 26.1.2
- 数据包格式：`101`
- 需要将数据包放入世界的 `datapacks` 文件夹。
- 安装后在游戏内执行：

```mcfunction
/reload
```

首次安装或更新后，建议执行：

```mcfunction
/function #fzsd:deep_reinstall
```

如果使用 Carpet 脚本，请将 `scripts/fzsd_score.sc` 放入对应世界的 `scripts` 文件夹，并安装兼容版本的 Carpet Mod。

## 管理员命令

管理员可以执行：

```mcfunction
/function admin.fzsd:admin
```

该页面可以安装、卸载或重装模块，也可以调整模块权限和日志等级。

## 计分板 ID

常用显示计分板 ID：

```text
fzsd.module.scoreboard.display.general
fzsd.module.scoreboard.display.activation
fzsd.module.scoreboard.display.aviating_distance
fzsd.module.scoreboard.display.damage_taken
fzsd.module.scoreboard.display.death_count
fzsd.module.scoreboard.display.dig_count
fzsd.module.scoreboard.display.fishing_count
fzsd.module.scoreboard.display.kill_count
fzsd.module.scoreboard.display.placement_count
fzsd.module.scoreboard.display.trade_count
```

## 版本说明

- `3.3.0`：基于 FZ Survival Datapack 3.3 的功能版本。
- `26.1.2`：本仓库针对 Minecraft 26.1.2 的兼容适配版本。
- 幻翼提醒使用 `time query minecraft:day` 获取当天时间，避免误用世界总时间。
- 交互器快捷方式使用真实潜行统计量检测，以避免新版 advancement 条件误触发。

## 原作者与致谢

本项目不是 FZ Survival Datapack 的原始创作，原作版权和核心设计属于原作者：

- 原作者：**Harvey_Husky**
- Gitee：<https://gitee.com/harvey-husky>
- Bilibili：<https://space.bilibili.com/677233356>
- 原项目：<https://gitee.com/harvey-husky/fz-survival-datapack>
- 原项目许可协议：<https://gitee.com/harvey-husky/fz-survival-datapack/blob/dev/3.0/LICENSE>

特别感谢：

1. Harvey_Husky，感谢创作 FZ Survival Datapack、提供模块化结构和原始源码。
2. 工作目录中的 `fzsd-26.2-3.3.0` 移植构建，感谢其对新版谓词、advancement 和函数结构的适配参考。
3. `fz-survival-datapack-dev-3.1` 1.21 存档构建，感谢其提供交互器和扫地机运行逻辑的实际参考。
4. FZ Survival Datapack 社区及相关二次移植项目，感谢提供兼容性测试、问题反馈和实现思路。

## 许可与再发布

请在再发布或修改本项目时：

- 保留原作者信息和原项目许可协议；
- 不移除或修改原作者署名；
- 明确注明本项目是适配/修改版本，而非原始项目；
- 遵守上游 FZSD 许可协议中的再发布、修改和署名要求。

本仓库仅提供 Minecraft 数据包文件，不对使用数据包造成的存档损坏、计分板变化或服务器问题承担责任。使用前请备份世界。

## 反馈

提交问题时，请附上：

- Minecraft 版本；
- 数据包版本；
- `/datapack list` 输出；
- `/reload` 后的报错信息；
- 可复现问题的操作步骤。
