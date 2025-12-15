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
