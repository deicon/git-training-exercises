#!/bin/bash

# Git Training - Example Project Setup
# Dieses Skript erstellt ein vollständiges Git-Repository für Übungszwecke

set -e

echo "🚀 Git Training - Example Project Setup"
echo "========================================"

# Prüfen ob wir im richtigen Verzeichnis sind
if [ ! -d "example-project" ]; then
    echo "❌ Bitte führe dieses Skript aus dem git-training Verzeichnis aus"
    exit 1
fi

cd example-project

# Aufräumen falls bereits vorhanden
if [ -d ".git" ]; then
    echo "⚠️  Repository existiert bereits. Lösche altes Repository..."
    rm -rf .git
fi

echo ""
echo "📁 Erstelle Git Repository..."
git init -b main

# Git Konfiguration für dieses Projekt
git config user.name "Git Trainer"
git config user.email "trainer@example.com"

echo ""
echo "📝 Erstelle Projektstruktur..."

# Basis-Projektstruktur
mkdir -p src/{components,utils,services}
mkdir -p tests
mkdir -p docs

# README erstellen
cat > README.md << 'EOF'
# Example Project - Git Training

Dieses Projekt dient als Übungsumgebung für Git-Trainings.

## Projektstruktur

- `src/` - Quellcode
  - `components/` - UI-Komponenten
  - `utils/` - Hilfsfunktionen
  - `services/` - Backend-Services
- `tests/` - Tests
- `docs/` - Dokumentation

## Setup

```bash
npm install
npm test
```

## Version

Current Version: 1.0.0
EOF

# package.json erstellen
cat > package.json << 'EOF'
{
  "name": "git-training-example",
  "version": "1.0.0",
  "description": "Example project for Git training",
  "main": "src/index.js",
  "scripts": {
    "test": "echo \"Running tests...\" && exit 0",
    "start": "node src/index.js"
  },
  "keywords": ["git", "training"],
  "author": "Git Trainer",
  "license": "MIT"
}
EOF

# .gitignore erstellen
cat > .gitignore << 'EOF'
node_modules/
dist/
*.log
.DS_Store
.env
coverage/
EOF

# Erste Dateien
cat > src/index.js << 'EOF'
// Main Entry Point
console.log('Welcome to Git Training Example!');

function main() {
    console.log('Application started');
}

main();
EOF

cat > src/utils/helpers.js << 'EOF'
// Helper Functions

function formatDate(date) {
    return date.toISOString();
}

function capitalize(str) {
    return str.charAt(0).toUpperCase() + str.slice(1);
}

module.exports = {
    formatDate,
    capitalize
};
EOF

cat > tests/helpers.test.js << 'EOF'
// Tests for helper functions
const { capitalize } = require('../src/utils/helpers');

test('capitalize function', () => {
    expect(capitalize('hello')).toBe('Hello');
});
EOF

echo ""
echo "💾 Erstelle Initial Commit..."
git add .
git commit -m "Initial commit: Project setup"

echo ""
echo "🌿 Erstelle develop Branch..."
git switch -c develop

# Entwicklung in develop
cat > src/components/Button.js << 'EOF'
// Button Component

class Button {
    constructor(label) {
        this.label = label;
    }

    render() {
        return `<button>${this.label}</button>`;
    }
}

module.exports = Button;
EOF

git add src/components/Button.js
git commit -m "Add Button component"

cat > src/components/Input.js << 'EOF'
// Input Component

class Input {
    constructor(type = 'text') {
        this.type = type;
    }

    render() {
        return `<input type="${this.type}" />`;
    }
}

module.exports = Input;
EOF

git add src/components/Input.js
git commit -m "Add Input component"

# Zurück zu main und merge
git switch main
git merge develop -m "Merge develop into main: Add UI components"

# Tag für Release
git tag -a v1.0.0 -m "Release 1.0.0: Initial release with basic components"

echo ""
echo "🌿 Erstelle feature Branch..."
git switch -c feature/user-auth

cat > src/services/auth.js << 'EOF'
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
EOF

git add src/services/auth.js
git commit -m "Add authentication service"

cat > tests/auth.test.js << 'EOF'
// Tests for authentication
const AuthService = require('../src/services/auth');

test('user registration', () => {
    const auth = new AuthService();
    expect(auth.register('john', 'pass123')).toBe(true);
});
EOF

git add tests/auth.test.js
git commit -m "Add authentication tests"

# Bugfix Branch erstellen
git switch develop
git switch -c bugfix/fix-button-label

# Simuliere einen Bug-Fix
cat > src/components/Button.js << 'EOF'
// Button Component

class Button {
    constructor(label) {
        this.label = label || 'Click me'; // Default label hinzugefügt
    }

    render() {
        return `<button>${this.label}</button>`;
    }
}

module.exports = Button;
EOF

git add src/components/Button.js
git commit -m "Fix: Add default label for Button component"

# Weitere Feature-Branch
git switch develop
git switch -c feature/data-service

cat > src/services/dataService.js << 'EOF'
// Data Service

class DataService {
    constructor() {
        this.data = [];
    }

    add(item) {
        this.data.push(item);
    }

    getAll() {
        return this.data;
    }

    findById(id) {
        return this.data.find(item => item.id === id);
    }
}

module.exports = DataService;
EOF

git add src/services/dataService.js
git commit -m "WIP: Add data service"

cat >> src/services/dataService.js << 'EOF'

    // Additional methods
    update(id, updates) {
        const index = this.data.findIndex(item => item.id === id);
        if (index !== -1) {
            this.data[index] = { ...this.data[index], ...updates };
            return true;
        }
        return false;
    }

    delete(id) {
        const index = this.data.findIndex(item => item.id === id);
        if (index !== -1) {
            this.data.splice(index, 1);
            return true;
        }
        return false;
    }
}

module.exports = DataService;
EOF

# Entferne das doppelte module.exports
sed -i.bak '$ d' src/services/dataService.js
rm src/services/dataService.js.bak

git add src/services/dataService.js
git commit -m "Add update and delete methods to DataService"

# Zurück zu main
git switch main

echo ""
echo "✅ Setup abgeschlossen!"
echo ""
echo "📊 Repository Übersicht:"
echo "========================"
git log --all --graph --decorate --oneline --abbrev-commit

echo ""
echo "🌿 Verfügbare Branches:"
git branch -a

echo ""
echo "🏷️  Tags:"
git tag -l

echo ""
echo "📍 Aktueller Stand:"
echo "Branch: $(git branch --show-current)"
echo "Commit: $(git rev-parse --short HEAD)"

echo ""
echo "🎯 Nächste Schritte:"
echo "1. Erkunde die Branches: git log --all --graph --oneline"
echo "2. Probiere Worktrees aus: git worktree add ../worktrees/review feature/user-auth"
echo "3. Übe Interactive Rebase: git switch feature/data-service && git rebase -i develop"
echo "4. Experimentiere mit dem Stash"
echo ""
echo "Viel Erfolg! 🚀"
