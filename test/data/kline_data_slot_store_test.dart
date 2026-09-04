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
  test('KlineData binds candle indicator slots to columnar row views', () {
    final data = KlineData(_spec);
    data.replace(_candles([3000, 2000, 1000]), slotCount: 2);

    expect(data.list, everyElement(predicate<FlexiCandleModel>((model) => model.hasColumnarSlots)));
    expect(data.list[0].slotCount, 2);

    data.list[1][0] = 'middle';
    expect(data.list[1][0], 'middle');
    expect(data.list[0][0], isNull);
    expect(data.list[2][0], isNull);

    data.dispose();
  });

  test('columnar slots stay attached to candles when latest insert shifts row indexes', () {
    final data = KlineData(_spec);
    data.replace(_candles([3000, 2000, 1000]), slotCount: 2);

    data.list[0][0] = 'latest-before';
    data.list[1][0] = 'middle-before';
    data.list[2][0] = 'oldest-before';

    final range = data.updateLatest(_candles([4000, 3000]), slotCount: 2);

    expect(range, const Range(0, 2));
    expect(data.list.map((model) => model.ts), [4000, 3000, 2000, 1000]);
    expect(data.list, everyElement(predicate<FlexiCandleModel>((model) => model.hasColumnarSlots)));

    expect(data.list[0][0], isNull, reason: 'new candle starts without computed slot data');
    expect(data.list[1][0], 'latest-before', reason: 'same-timestamp update preserves existing computed slot data');
    expect(data.list[2][0], 'middle-before', reason: 'old row 1 moved to row 2 with its slot data');
    expect(data.list[3][0], 'oldest-before', reason: 'old row 2 moved to row 3 with its slot data');

    data.dispose();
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
