import test from 'node:test'
import assert from 'node:assert/strict'
import { add, listTitles } from './src/list.js'

test('list preserves insertion order', () => {
	const list = add(add([], 'b'), 'a')
	assert.deepEqual(listTitles(list), ['b', 'a'])
})
