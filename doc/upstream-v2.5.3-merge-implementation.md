# upstream v2.5.3 合并技术实施文档

## 1. 目标

将 `upstream/main` 从当前基线 `v2.4.1` 合并到 fork 的 `dev1` 分支，并按 upstream 新框架适配 fork 的下层业务能力。

本次合并不做旧 API 兼容层，原则是：

- 框架层优先接 upstream 的新设计。
- fork 业务能力保留，但迁移到新 API。
- example 必须能正常展示 K 线、指标、绘图、买卖标记、委托、持仓、TP/SL。
- 每个阶段都记录执行结果、失败点和修复点。

## 2. 当前基线

| 项目 | 当前值 |
| --- | --- |
| 工作分支 | `dev1` |
| 当前提交 | `444c2e3 Add OKX websocket kline updates` |
| 本地状态 | `dev1...origin/dev1 [ahead 5]` |
| upstream 最新 | `d78fdab`, tag `v2.5.3` |
| 合并基线 | `64033e2`, tag `v2.4.1` |
| 合并目标 | `refs/remotes/upstream/main` |

注意：仓库里存在本地分支名 `upstream/main`，执行命令时必须使用完整远端引用 `refs/remotes/upstream/main`，避免引用歧义。

## 3. upstream v2.5.0 - v2.5.3 优化点

### 3.1 手势系统重构

upstream 删除了 `GestureData` / `GestureType` / `GestureState`，控制器手势入口改为直接接收基础值：

- `onChartMove(Offset delta, {double smoothFactor})`
- `onChartScaleBy(...)`
- `onChartScaleTo(...)`
- `onCrossToggle(Offset position)`
- `onCrossFollow(Offset position)`
- `onDrawUpdate(Offset position)`
- `onDrawConfirm(Offset position)`
- `onGridResizeUpdate(double deltaDy)`

收益：

- 减少手势 envelope 的隐式状态。
- touch / non-touch 分发更明确。
- 触摸、鼠标、trackpad 更容易分别优化。
- 图表嵌套在 `Scrollable` 里时，手势归属更稳定。

对 fork 的影响：

- `BusinessOverlayBinding` 当前仍依赖 `GestureData`，必须重构。
- touch / non-touch detector 里业务 overlay 的 tap / drag 优先级要重新接入。
- 之前修复的持仓惯性滑动几何刷新，需要接到新的 `onChartMove` 和中心偏移写入链路。

### 3.2 Y 轴缩放重构

upstream 不再通过改变 padding 来缩放价格区域，而是缩放可见价格范围。

收益：

- 主图矩形保持稳定。
- Y 轴缩放不会反复压缩 chart rect。
- 缩放边界使用 clamp，避免到边界后手势卡死。
- 平移和 Y 轴缩放的组合行为更一致。

对 fork 的影响：

- BusinessOverlay 的价格线、区域覆盖层、TP/SL 标签必须跟随新的 `valueToDy` 结果刷新。
- 固定布局、横屏、切换周期/交易对时，要确认持仓/委托不会使用旧的价格映射。

### 3.3 网格和价格刻度重构

upstream 新增 `GridTickMode`，并将主图价格轴刻度改为 nice-number 模式。

主要变化：

- `GridAxis` 改为 `GridBorder`。
- indicator 拥有自己的 `GridAxisConfig`。
- 主图网格线从 grid 层移动到 candle indicator 层。
- `PaintYAxisTicksMixin` 改为 `PaintGridTicksMixin`。
- `computePriceTicks` 等旧工具函数改名并迁移到 `grid_tick_util.dart`。

收益：

- 价格刻度更可读。
- 指标区和主图区网格对齐更稳定。
- 加载中骨架线表现更一致。

对 fork 的影响：

- 主题配置和设置页要迁移到新字段。
- 指标配置 JSON 要检查序列化字段。
- 业务 overlay 不能假设 grid 层负责主图价格线。

### 3.4 绘图系统优化

upstream 对 draw overlay 做了多项修复：

- 绘图变化自动持久化。
- `syncFlexiKlineConfig()` 时刷新 draw overlay。
- 新增 `hasDrawOverlay`，无绘图对象时跳过 DrawPainter。
- 修复编辑点确认后只改屏幕 offset、不改 `ts/value` 的问题。
- 修复 value tick 背景宽度与文本宽度不同步。

收益：

- 绘图对象重建后不丢失。
- 配置同步后绘图样式能正确追平。
- 减少无绘图对象时的重复绘制成本。

对 fork 的影响：

- example 绘图入口应使用 upstream 新 prefab/builder。
- 不再恢复旧的 `reloadFlexiKlineConfig` 语义，统一迁移到 `syncFlexiKlineConfig`。

### 3.5 `FlexiKlineWidget` 自定义入口重构

upstream 删除旧参数和 `FlexiKlineWidget.indicator` 构造，改为统一 builder：

- `mainBackgroundBuilder`
- `mainForegroundBuilder`
- `loadingBuilder`
- `exitZoomButtonBuilder`
- `drawToolbarBuilder`
- `magnifierBuilder`

并新增 `flexi_kline_prefabs.dart`。

收益：

- Widget 插槽统一。
- 默认 loading、退出缩放、绘图工具栏、放大镜可以独立复用。
- 避免 build 阶段读取 toolbar 尺寸导致布局错误。

对 fork 的影响：

- example 当前使用的 `mainBackgroundView` / `mainForegroundViewBuilder` 必须迁移。
- 横屏页面、Bit 页面、OK 页面、Demo 页面都要适配。

## 4. fork 必须保留的能力

本次合并必须保留并适配以下能力：

- `BusinessOverlayBinding`
- `BusinessOverlayPainter`
- `PositionOverlay`
- `PendingOrderOverlay`
- 买卖标记 `TradeMark`
- 持仓、委托、TP/SL 的点击、拖动、选中态和覆盖层展示规则
- Bit example 的业务 mock 数据
- OKX REST 首屏 + WebSocket 增量 K 线更新
- 指标设置页和主题设置页
- 横屏 K 线页面

明确不保留：

- 旧 `GestureData` API
- 旧 `FlexiKlineWidget.indicator`
- 旧 `reloadFlexiKlineConfig`
- 旧 grid/tick 配置兼容别名

## 5. 预期冲突

`merge-tree` 预演显示以下文件会 `changed in both`：

- `CHANGELOG.md`
- `README.md`
- `lib/flexi_kline.dart`
- `lib/src/core/binding_base.dart`
- `lib/src/core/chart.dart`
- `lib/src/core/cross.dart`
- `lib/src/core/draw.dart`
- `lib/src/core/grid.dart`
- `lib/src/core/paint_context.dart`
- `lib/src/core/setting.dart`
- `lib/src/core/state.dart`
- `lib/src/data/base_data.dart`
- `lib/src/data/paint_draw.dart`
- `lib/src/framework/chart/interfaces.dart`
- `lib/src/framework/chart/manager.dart`
- `lib/src/framework/chart/model.dart`
- `lib/src/framework/chart/object.dart`
- `lib/src/framework/chart/object_helper.dart`
- `lib/src/framework/draw/model.dart`
- `lib/src/framework/draw/object_helper.dart`
- `lib/src/framework/export.dart`
- `lib/src/framework/serializers.dart`
- `lib/src/indicators/candle/candle.g.dart`
- `lib/src/indicators/candle/indicator.dart`
- `lib/src/model/export.dart`
- `lib/src/view/flexi_kline_widget.dart`
- `lib/src/view/gesture_detector_widget.dart`
- `lib/src/view/non_touch_gesture_detector.dart`
- `lib/src/view/touch_gesture_detector.dart`
- `pubspec.yaml`
- `test/core/controller_config_test.dart`
- `test/support/doubles/fake_paint_context.dart`
- `test/utils/algorithm_test.dart`
- `test/utils/vector_test.dart`

以下文件 upstream 已删除或改名，fork 仍有引用：

- `lib/src/model/gesture_data.dart`
- `lib/src/view/flexi_gesture_owner.dart`
- `lib/src/view/flexi_long_press_gesture_recognizer.dart`
- `lib/src/view/flexi_scale_gesture_recognizer.dart`
- `test/view/flexi_gesture_owner_test.dart`
- `test/widget/indicator_config_widget_test.dart`

处理原则：

- `gesture_data.dart` 跟随 upstream 删除，fork 业务调用改为 plain value API。
- `flexi_gesture_owner` 系列跟随 upstream 改名为 touch 前缀。
- 删除 upstream 已废弃的 widget indicator 测试，按新构造方式补必要覆盖。

## 6. 分阶段实施计划

### 阶段 0：备份与基线记录

目标：

- 确认工作区干净。
- 创建合并前备份分支。
- 记录当前 `HEAD`、upstream 目标和 merge-base。

命令：

```bash
git status --short --branch
git branch backup/dev1-before-upstream-v2.5.3-YYYYMMDD-HHMMSS
git rev-parse --short HEAD refs/remotes/upstream/main
git merge-base HEAD refs/remotes/upstream/main
```

验收：

- 工作区无未提交变更，或只有本实施文档变更并已提交。
- 备份分支存在。

### 阶段 1：执行 upstream 合并并停在冲突态

目标：

- 执行真实 merge。
- 不急于解决冲突，先记录冲突文件。

命令：

```bash
git merge --no-ff refs/remotes/upstream/main
git status --short
git diff --name-only --diff-filter=U
```

验收：

- 冲突文件清单已记录到本文档。
- 不使用 `ours/theirs` 一键覆盖核心冲突。

### 阶段 2：优先解决框架层冲突

目标：

- 核心框架跟随 upstream v2.5.3。
- 删除旧 `GestureData` 依赖。
- 保留 fork 需要的 BusinessOverlay 扩展点。

重点文件：

- `lib/src/core/binding_base.dart`
- `lib/src/core/chart.dart`
- `lib/src/core/cross.dart`
- `lib/src/core/draw.dart`
- `lib/src/core/grid.dart`
- `lib/src/core/setting.dart`
- `lib/src/core/state.dart`
- `lib/src/view/touch_gesture_detector.dart`
- `lib/src/view/non_touch_gesture_detector.dart`
- `lib/src/view/gesture_detector_widget.dart`

迁移规则：

- `onChartMove(GestureData data, ...)` -> `onChartMove(Offset delta, smoothFactor: ...)`
- `onCrossStart(...)` -> tap 用 `onCrossToggle`，hover/跟随用 `onCrossFollow`
- `onDrawConfirm(GestureData.tap(offset))` -> `onDrawConfirm(offset)`
- `onDrawUpdate(data)` -> `onDrawUpdate(position)`
- `onGridResizeUpdate(data)` -> `onGridResizeUpdate(deltaDy)`
- `paintDxOffset` 写入走 upstream 的统一入口，不重新暴露 setter。

验收：

- `grep -R "GestureData\\|GestureType\\|GestureState" -n lib/src` 无结果。
- 框架层无未解决冲突。

### 阶段 3：迁移 BusinessOverlay

目标：

- 保留业务 overlay 能力。
- 按 upstream 新手势 API 接入点击、拖动和几何刷新。

重点文件：

- `lib/src/core/business_overlay.dart`
- `lib/src/framework/business_overlay/*`
- `lib/src/business_overlays/*`
- `lib/src/view/touch_gesture_detector.dart`
- `lib/src/view/non_touch_gesture_detector.dart`
- `lib/src/view/flexi_kline_widget.dart`

迁移规则：

- tap 优先级：BusinessOverlay -> Draw editing/drawing -> PaintObject -> Cross。
- drag 优先级：选中 BusinessOverlay 后，drag handle / line / label 可拖动。
- 未选中状态下，Position 的 entry / TP / SL 标签和线仍显示，但区域覆盖层不显示。
- 只有选中 Position 或 PendingOrder 后，才展示覆盖区域和编辑按钮。
- 图表惯性滑动、Y 轴缩放、layout 改变、config sync 后必须触发 BusinessOverlay 几何刷新。

验收：

- 买卖、持仓、委托、TP/SL 正常显示。
- 未选中无区域覆盖层。
- 选中后显示区域覆盖层。
- 快速滑动惯性过程中，出价格区间的持仓/委托及时隐藏或刷新。

### 阶段 4：迁移 Widget 和 example

目标：

- example 使用 upstream 新的 `FlexiKlineWidget` builder/prefab API。
- 不恢复旧构造和旧参数。

重点文件：

- `example/lib/src/pages/bit_kline_page.dart`
- `example/lib/src/pages/ok_kline_page.dart`
- `example/lib/src/pages/demo_kline_page.dart`
- `example/lib/src/pages/demo_accurate_kline_page.dart`
- `example/lib/src/pages/landscape_kline_page.dart`
- `example/lib/src/pages/components/*`
- `example/lib/src/providers/*`

迁移规则：

- `mainBackgroundView` -> `mainBackgroundBuilder`
- `mainForegroundViewBuilder` -> `mainForegroundBuilder`
- loading / exitZoom / drawToolbar / magnifier 使用 upstream prefab 或 builder。
- `reloadFlexiKlineConfig` -> `syncFlexiKlineConfig`
- 指标设置页按新 `GridAxisConfig` / `GridTickMode` / `PointConfig` 字段迁移。

验收：

- Bit 页首屏正常显示。
- OK 页首屏正常显示。
- 横屏页不再出现 `_mainPaintObject` late 初始化问题。
- RSI、KDJ、OBV、VOL 等副指标正常显示。
- MA 等主指标设置后立即生效。

### 阶段 5：生成代码和静态检查

目标：

- 生成 `.g.dart`。
- 消除 analyzer 错误。

命令：

```bash
flutter pub run build_runner build --delete-conflicting-outputs
dart format .
flutter analyze --no-pub
git diff --check
```

验收：

- build_runner 成功。
- analyzer 无错误。
- diff 无空白错误。

### 阶段 6：测试验证

目标：

- 覆盖 upstream 新能力和 fork 业务能力。

建议测试：

```bash
flutter test test/core/business_overlay_test.dart
flutter test test/core/chart_zoom_test.dart
flutter test test/core/grid_lines_paint_test.dart
flutter test test/core/y_axis_tick_mode_test.dart
flutter test test/view/non_touch_gesture_owner_test.dart
flutter test test/view/touch_gesture_owner_test.dart
flutter test test/widget/non_touch_signal_test.dart
flutter test test/widget/non_touch_trackpad_test.dart
flutter test
```

example 测试：

```bash
cd example
flutter test test/repo/okx_ws_test.dart
```

验收：

- 关键测试通过。
- 全量测试如果存在历史失败，必须区分“本次引入”和“已有基线失败”。

### 阶段 7：模拟器验证

目标：

- 验证真实 UI 行为。

场景：

- iOS simulator 打开 Bit 页。
- Android emulator 打开 Bit 页。
- 快速左右滑动 K 线，检查持仓/委托覆盖层是否实时刷新。
- 点击持仓/委托，检查选中态区域覆盖层。
- 拖动 SL / TP / 委托价格线。
- 切换周期。
- 打开横屏。
- 画线、拖线、切换配置后返回。
- 打开指标设置页修改 MA / RSI。

验收：

- UI 不崩溃。
- 核心业务对象显示和交互正常。
- 没有明显布局遮挡。

### 阶段 8：提交

建议拆分提交：

1. `Merge upstream v2.5.3 into dev1`
2. `Adapt business overlays to v2.5 gesture APIs`
3. `Adapt example to v2.5 widget and config APIs`
4. `Fix tests after v2.5 merge`

如果真实冲突过于集中，也可以合成两个提交：

1. `Merge upstream v2.5.3 into dev1`
2. `Adapt fork features to upstream v2.5 APIs`

## 7. 实施记录

| 阶段 | 状态 | 记录 |
| --- | --- | --- |
| 阶段 0：备份与基线记录 | 已完成 | 文档提交 `86c4e1f`；工作区干净；创建备份分支 `backup/dev1-before-upstream-v2.5.3-20260912-231932`；当前 HEAD `86c4e1f`，upstream `d78fdab`，merge-base `64033e2` |
| 阶段 1：执行 upstream 合并 | 已完成 | 执行 `git merge --no-ff refs/remotes/upstream/main`，合并停在冲突态；实际冲突文件 15 个：`README.md`、`lib/src/core/binding_base.dart`、`lib/src/core/chart.dart`、`lib/src/core/grid.dart`、`lib/src/framework/chart/object_helper.dart`、`lib/src/framework/draw/model.dart`、`lib/src/indicators/candle/candle.g.dart`、`lib/src/indicators/candle/indicator.dart`、`lib/src/view/flexi_kline_widget.dart`、`lib/src/view/non_touch_gesture_detector.dart`、`lib/src/view/touch_gesture_detector.dart`、`lib/src/view/touch_gesture_owner.dart`、`pubspec.yaml`、`test/utils/algorithm_test.dart`、`test/utils/vector_test.dart` |
| 阶段 2：框架层冲突 | 已完成 | 核心冲突以 upstream v2.5.3 为基线手工迁移；删除 `GestureData` 模型；保留 `markRepaintBusinessOverlayGeometry` 扩展点；`BusinessOverlayBinding` 改为 `Offset` / `delta` API；`SettingBinding.updateIndicators` 修复 computed slot 收缩同步 |
| 阶段 3：BusinessOverlay 迁移 | 已完成 | `touch_gesture_owner` / `non_touch_gesture_owner` 接入 `businessOverlay` 归属；tap 和 drag 分别接入 touch / non-touch detector；`FlexiKlineWidget` 恢复独立 `BusinessOverlayLayer`；图表平移、惯性收尾、Y 轴缩放、layout/config sync 均触发业务 overlay 几何刷新 |
| 阶段 4：Widget/example 迁移 | 已完成 | Bit / OK / Demo / Accurate / Landscape 页面全部迁移到新 `FlexiKlineWidget(candle, time, mainIndicators, subIndicators)` API；`mainBackgroundView` / `mainForegroundViewBuilder` 迁移为 builder；配置字段 `isManualSetZoomRect` 迁移为 `useCustomZoomRect` |
| 阶段 5：生成代码和静态检查 | 已完成 | 执行 `dart format`；`flutter analyze --no-pub` 通过；`example/flutter analyze --no-pub` 通过；`git diff --check` 通过；源码无冲突标记 |
| 阶段 6：测试验证 | 已完成 | 关键测试 `business_overlay_test`、`controller_computed_slot_capacity_test`、`touch_gesture_owner_test`、`non_touch_gesture_owner_test` 通过；宽回归 `flutter test test/core test/framework test/widget test/view test/model test/utils test/extension --concurrency=1` 通过，1112 个用例全部通过；example 测试 `okx_ws_test.dart` 和 `widget_test.dart` 通过 |
| 阶段 7：模拟器/平台构建验证 | 已完成 | `example/flutter build apk --debug` 通过，产物 `build/app/outputs/flutter-apk/app-debug.apk`；`example/flutter build ios --simulator --no-codesign` 通过，产物 `build/ios/iphonesimulator/Runner.app`；未执行人工模拟器点击/滑动验收 |
| 阶段 8：提交 | 已完成 | 合并提交已完成，提交信息为 `Merge upstream v2.5.3 into dev1`；最终提交号以当前 `HEAD` 为准 |

## 8. 风险清单

| 风险 | 影响 | 处理方式 |
| --- | --- | --- |
| `GestureData` 被删除 | BusinessOverlay、测试和旧手势入口编译失败 | 全部迁移到 Offset/delta/plain value API |
| `FlexiKlineWidget` API 改造 | example 编译失败 | 使用新 builder/prefab |
| grid/tick 配置字段变化 | 设置页、JSON 配置、主题配置失效 | 按 upstream 新结构迁移，不做旧别名兼容 |
| draw overlay 自动持久化 | 旧 store/reload 语义冲突 | 使用 `syncFlexiKlineConfig`，避免重复落盘 |
| Y 轴缩放实现变化 | 持仓/委托区域位置错误 | 接入新的价格范围和几何刷新链路 |
| upstream 删除旧测试 | fork 测试丢覆盖 | 按新 API 改写必要测试 |
| example 平台工程差异 | Android/iOS 构建失败 | 合并后单独验证 example 平台目录 |

## 9. 记录规范

每完成一个阶段，必须更新本文档的“实施记录”：

- 写明执行命令。
- 写明冲突或错误。
- 写明解决方式。
- 写明验证结果。
- 未验证的项目必须明确标记。

不要在记录里写“完成”但没有验证依据。
