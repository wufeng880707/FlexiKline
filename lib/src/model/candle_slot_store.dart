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

import 'dart:collection';

/// Columnar indicator slot storage for a [KlineData] candle list.
///
/// A candle keeps only a lightweight [CandleSlotRow] view. Slot columns are
/// allocated lazily on first write, so newly loaded history no longer allocates
/// one fixed-size slot list per candle before any indicator has data.
final class CandleSlotStore {
  CandleSlotStore({int rowCount = 0, int capacity = 0})
      : _rowCount = rowCount,
        _capacity = capacity,
        _columns = List<List<Object?>?>.filled(capacity, null, growable: true);

  int _rowCount;
  int _capacity;
  final List<List<Object?>?> _columns;

  int get rowCount => _rowCount;
  int get capacity => _capacity;

  CandleSlotRow row(int rowIndex) => CandleSlotRow._(this, rowIndex);

  void resize({required int rowCount, required int capacity}) {
    if (capacity < 0) {
      throw RangeError.range(capacity, 0, null, 'capacity');
    }
    if (rowCount < 0) {
      throw RangeError.range(rowCount, 0, null, 'rowCount');
    }

    _rowCount = rowCount;
    _capacity = capacity;
    if (_columns.length > capacity) {
      _columns.length = capacity;
    } else {
      while (_columns.length < capacity) {
        _columns.add(null);
      }
    }

    for (int i = 0; i < _columns.length; i++) {
      final column = _columns[i];
      if (column == null) continue;
      if (column.length > rowCount) {
        column.length = rowCount;
      } else {
        while (column.length < rowCount) {
          column.add(null);
        }
      }
    }
  }

  Object? valueAt(int rowIndex, int slotIndex) {
    _checkRow(rowIndex);
    _checkSlot(slotIndex);
    return _columns[slotIndex]?[rowIndex];
  }

  void setValueAt(int rowIndex, int slotIndex, Object? value) {
    _checkRow(rowIndex);
    _checkSlot(slotIndex);
    final column = _columns[slotIndex] ??= List<Object?>.filled(_rowCount, null, growable: true);
    column[rowIndex] = value;
  }

  void _checkRow(int rowIndex) {
    if (rowIndex < 0 || rowIndex >= _rowCount) {
      throw RangeError.index(rowIndex, this, 'rowIndex', null, _rowCount);
    }
  }

  void _checkSlot(int slotIndex) {
    if (slotIndex < 0 || slotIndex >= _capacity) {
      throw RangeError.index(slotIndex, this, 'slotIndex', null, _capacity);
    }
  }
}

final class CandleSlotRow extends ListBase<Object?> {
  CandleSlotRow._(this._store, this._rowIndex);

  final CandleSlotStore _store;
  final int _rowIndex;

  @override
  int get length => _store.capacity;

  @override
  set length(int newLength) {
    if (newLength != _store.capacity) {
      throw UnsupportedError('CandleSlotRow is fixed length. Rebuild the owning KlineData slot store instead.');
    }
  }

  @override
  Object? operator [](int index) => _store.valueAt(_rowIndex, index);

  @override
  void operator []=(int index, Object? value) => _store.setValueAt(_rowIndex, index, value);
}
