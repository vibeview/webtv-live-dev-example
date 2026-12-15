// The TVs' browsers are old Chromium builds: compile down to the oldest one you support.
// Chrome 53 is LG webOS TV 4.x; Samsung Tizen 5.0 is Chrome 63. core-js (the first entry in
// webpack.config.js) adds the missing built-ins (Promise.prototype.finally, Array.prototype.flat...).
module.exports = {
  presets: [['@babel/preset-env', { targets: { chrome: '53' } }]],
};
