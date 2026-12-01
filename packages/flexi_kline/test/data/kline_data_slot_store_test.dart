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

import 'package:flexi_kline/src/data/kline_data.dart';
import 'package:flexi_kline/src/model/export.dart';
import 'package:flutter_test/flutter_test.dart';

const _spec = KlineSpec(symbol: 'SLOT-STORE', interval: invalidInterval);

void main() {
  test('indicator slots stay attached to their candle during a latest update', () {
    final data = KlineData(_spec);
    addTearDown(data.dispose);
    data.replace(_candles([1000, 2000, 3000]), slotCount: 2);
    expect(data.list.every((model) => model.slotCount == 2), isTrue);
    data.list[0][0] = 'oldest';
    data.list[1][0] = 'middle';
    data.list[2][0] = 'latest';

    final range = data.updateLatest(_candles([3000, 4000]), slotCount: 2);

    expect(range, const Range(2, 4));
    expect(data.list.map((model) => model.ts), [1000, 2000, 3000, 4000]);
    expect(data.list[0][0], 'oldest');
    expect(data.list[1][0], 'middle');
    expect(data.list[2][0], 'latest', reason: 'same timestamp preserves computed slots');
    expect(data.list[3][0], isNull, reason: 'new candle starts without computed slots');
  });
}

List<CandleModel> _candles(List<int> timestamps) {
  return [
    for (final ts in timestamps)
      CandleModel(
        timestamp: ts,
        open: 10,
        high: 12,
        low: 8,
        close: 11,
        volume: 100,
      ),
  ];
}
