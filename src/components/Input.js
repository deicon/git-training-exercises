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
