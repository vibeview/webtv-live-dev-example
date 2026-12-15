import { message } from './message.js';

const loadedAt = new Date().toTimeString().slice(0, 8);

function show() {
  document.getElementById('message').textContent = message;
  document.getElementById('loaded').textContent = 'Page loaded at ' + loadedAt;
}

show();

// Hot reload: a new message.js replaces the old one in the running page (the load time stays).
if (module.hot) module.hot.accept('./message.js', show);
