// Tests for helper functions
const { capitalize } = require('../src/utils/helpers');

test('capitalize function', () => {
    expect(capitalize('hello')).toBe('Hello');
});
