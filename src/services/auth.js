// Authentication Service

class AuthService {
    constructor() {
        this.users = new Map();
    }

    register(username, password) {
        if (this.users.has(username)) {
            throw new Error('User already exists');
        }
        this.users.set(username, { password });
        return true;
    }

    login(username, password) {
        const user = this.users.get(username);
        if (!user || user.password !== password) {
            return false;
        }
        return true;
    }
}

module.exports = AuthService;
