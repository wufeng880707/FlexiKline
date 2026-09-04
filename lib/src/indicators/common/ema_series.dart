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

/// 计算 EMA，要求 [values] 按时间从旧到新排列。
List<FlexiNum?> calculateEmaSeries(List<FlexiNum?> values, int period) {
  final len = values.length;
  final result = List<FlexiNum?>.filled(len, null);
  if (len < period) return result;

  final multiplier = FlexiNum.fromNum(2.0 / (period + 1));
  final multiplierComplement = FlexiNum.one - multiplier;

  int firstValidIndex = -1;
  for (int i = 0; i < len; i++) {
    if (values[i] != null) {
      firstValidIndex = i;
      break;
    }
  }

  if (firstValidIndex == -1 || len < firstValidIndex + period) {
    return result;
  }

  FlexiNum sum = FlexiNum.zero;
  for (int i = firstValidIndex; i < firstValidIndex + period; i++) {
    sum += values[i]!;
  }
  result[firstValidIndex + period - 1] = sum.divNum(period);

  for (int i = firstValidIndex + period; i < len; i++) {
    final value = values[i];
    final prevEma = result[i - 1];
    if (value != null && prevEma != null) {
      result[i] = value * multiplier + prevEma * multiplierComplement;
    } else if (prevEma != null) {
      result[i] = prevEma;
    }
  }
  return result;
}
