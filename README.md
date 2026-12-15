# Web TV live dev example

Hello world with hot reload on a Samsung or LG TV, through [VibeView](https://vibeview.io).
Edit `src/message.js`, save, and the TV shows the change.

## Run

```bash
npm install
npm install -g vibeview
vibeview login
vibeview dev --platform tizen   # or webos
```

`vibeview dev` starts the dev server, builds the dev shell with your dev URL, uploads it and opens a session on a TV. The first run builds the shell twice: once to create the app, then with its dev URL.

## Files

- `vibeview.json`: dev server port and command, and how to build the shell.
- `shell/`: the dev shell, the app installed on the TV. `index.html` loads `main.js` from your dev URL; `tizen/config.xml` and `webos/appinfo.json` are the TVs' app files; `build.sh` fills in the URL and packages it.
- `webpack.config.js`: the dev server settings live dev needs.
- `babel.config.js`: compiles for older TV browsers (with `core-js` for missing built-ins).

Docs: [Live dev on Samsung and LG TVs](https://vibeview.io/docs/tv-testing#live-dev-on-samsung-and-lg-tvs)
