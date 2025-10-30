const person = {
  _name: '',

  getName: function() {
    return this._name;
  },

  setName: function(name) {
    if (typeof name === 'string' && name.trim() !== '') {
      this._name = name.trim();
    } else {
      throw new Error('Name must be a non-empty string');
    }
  }
};

module.exports = person;