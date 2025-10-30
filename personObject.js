const person = {
  _name: '',

  getName() {
    return this._name;
  },

  setName(name) {
    if (typeof name === 'string' && name.trim() !== '') {
      this._name = name.trim();
    } else {
      throw new Error('Name must be a non-empty string');
    }
  }
};

// Export the object to make it available when the file is required/imported
module.exports = person;