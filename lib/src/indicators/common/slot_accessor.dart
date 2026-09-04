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

import '../../model/export.dart';

extension TypedSlotAccessor on FlexiCandleModel {
  List<T?>? getTypedSlotList<T>(
    int dataIndex, [
    int? length,
    bool growExisting = true,
  ]) {
    List<T?>? list = getList<T>(dataIndex);
    if (list == null) {
      if (length == null || length <= 0) return null;
      list = List<T?>.filled(length, null, growable: false);
      setList(dataIndex, list);
      return list;
    }

    if (growExisting && length != null && list.length < length) {
      final grown = List<T?>.filled(length, null, growable: false);
      for (int i = 0; i < list.length; i++) {
        grown[i] = list[i];
      }
      setList(dataIndex, grown);
      list = grown;
    }
    return list;
  }

  bool hasAnyTypedSlotValue<T>(int dataIndex) => getTypedSlotList<T>(dataIndex)?.any((e) => e != null) ?? false;

  MinMax? typedSlotListMinmax<T>(
    int dataIndex,
    FlexiNum Function(T value) valueToFlexiNum,
  ) {
    final list = getTypedSlotList<T>(dataIndex);
    if (list == null) return null;

    MinMax? minmax;
    for (final value in list) {
      if (value == null) continue;
      final flexiValue = valueToFlexiNum(value);
      minmax ??= MinMax(max: flexiValue, min: flexiValue);
      minmax.updateMinMaxBy(flexiValue);
    }
    return minmax;
  }

  bool cleanTypedSlot(int dataIndex) => clean(dataIndex);
}
