import { test } from 'node:test';
import assert from 'node:assert/strict';
import { begruessung } from '../app/logik.js';

test('begrüßt mit Namen', () => {
  assert.equal(begruessung('Anna'), 'Hallo Anna!');
});

test('ohne Namen kommt eine neutrale Begrüßung', () => {
  assert.equal(begruessung('  '), 'Hallo!');
  assert.equal(begruessung(undefined), 'Hallo!');
});
