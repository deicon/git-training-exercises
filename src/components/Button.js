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
