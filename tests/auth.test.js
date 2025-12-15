// Tests for authentication
const AuthService = require('../src/services/auth');

test('user registration', () => {
    const auth = new AuthService();
    expect(auth.register('john', 'pass123')).toBe(true);
});
