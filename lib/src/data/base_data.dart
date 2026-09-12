// Copyright 2024 Andy.Zhao
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

part of 'kline_data.dart';

/// KlineData基类
///
/// [spec] K线规格配置
/// [loadingState] K线加载状态
/// [list] 蜡烛数据列表
/// [start] 当前绘制区域起始下标
/// [end] 当前绘制区域结束下标
/// 注: 对于BaseData的指标计算mixin: 仅保留计算逻辑, 不持有状态, 计算结果统一整合在[CandleModel]中.
abstract class BaseData with FlexiLog {
  @override
  String get logTag => '${spec.label ?? spec.symbol}-${spec.interval}';

  BaseData(
    KlineSpec spec, {
    KlineLoadingState loadingState = KlineLoadingState.none,
    List<FlexiCandleModel> list = const [],
    this.computeMode = ComputeMode.fast,
    IFlexiLogger? logger,
  })  : _spec = spec,
        _loadingState = loadingState,
        _list = List.of(list) {
    _bindSlotRows(_inferSlotCount(_list));
    _readOnlyList = UnmodifiableListView(_list);
    this.logger = logger;
    initData();
  }

  @protected
  void initData() {
    logd('initData BASE');
  }

  void dispose() {
    logd('dispose BASE');
    logger = null;
    _list.clear();
    start = 0;
    end = 0;
  }

  final ComputeMode computeMode;

  KlineSpec _spec;
  KlineSpec get spec => _spec;

  KlineLoadingState _loadingState;
  KlineLoadingState get loadingState => _loadingState;

  bool get invalid => spec.symbol.isEmpty;

  List<FlexiCandleModel> _list;
  late List<FlexiCandleModel> _readOnlyList;
  CandleSlotStore _slotStore = CandleSlotStore();
  List<FlexiCandleModel> get list => _readOnlyList;
  int get length => _list.length;
  bool get isEmpty => _list.isEmpty;
  bool get isNotEmpty => _list.isNotEmpty;

  @protected
  void replaceList(List<FlexiCandleModel> list, {int? slotCount}) {
    _list = list;
    _bindSlotRows(slotCount ?? _inferSlotCount(_list));
    _readOnlyList = UnmodifiableListView(_list);
  }

  @protected
  void bindSlotRows(int slotCount) {
    _bindSlotRows(slotCount);
    _readOnlyList = UnmodifiableListView(_list);
  }

  int _inferSlotCount(List<FlexiCandleModel> list) {
    var count = 0;
    for (final model in list) {
      if (model.slotCount > count) count = model.slotCount;
    }
    return count;
  }

  void _bindSlotRows(int slotCount) {
    if (_list.isEmpty) {
      _slotStore = CandleSlotStore(capacity: slotCount);
      return;
    }

    final previous = _list;
    final nextStore = CandleSlotStore(rowCount: previous.length, capacity: slotCount);
    for (int row = 0; row < previous.length; row++) {
      final model = previous[row];
      final copyCount = model.slotCount < slotCount ? model.slotCount : slotCount;
      for (int slot = 0; slot < copyCount; slot++) {
        final value = model[slot];
        if (value != null) nextStore.setValueAt(row, slot, value);
      }
    }
    _slotStore = nextStore;
    for (int row = 0; row < _list.length; row++) {
      _list[row] = _list[row].bindSlots(_slotStore.row(row));
    }
  }

  int _start = 0;

  /// 当前绘制区域起始下标 右
  int get start => _start;
  set start(int val) {
    _start = val.clamp(0, length);
  }

  int _end = 0;

  /// 当前绘制区域结束下标 左
  /// 注: 遍历时, 应 < end;
  int get end => _end;
  set end(int val) {
    _end = val.clamp(0, length);
  }

  bool checkStartAndEnd(int start, int end) {
    return isNotEmpty && start < end && start >= 0 && end <= length;
  }

  /// 当前绘制区间 `[start, end)` 是否可用。
  ///
  /// 为真时保证 `0 <= start < end <= length`, 即 [start] 与 `end - 1` 均为合法下标。
  /// 绘制期各入口以此担保下游, 见 [IPaintState.computeVisibleMinMax]。
  bool get canPaintChart => checkStartAndEnd(start, end);

  void updateState({KlineLoadingState state = KlineLoadingState.none});
}
