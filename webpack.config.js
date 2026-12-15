// The dev server VibeView reaches through your dev session's tunnel.
//
// VIBEVIEW_DEV_URL is your dev URL (https://<label>.vibeview.dev/<secret>/). `vibeview dev` sets
// it when it starts this server (devServerCommand in vibeview.json); if you start the server
// yourself, export it first: `export VIBEVIEW_DEV_URL=$(vibeview dev --platform tizen --print-dev-url)`.
const devUrl = process.env.VIBEVIEW_DEV_URL || 'http://localhost:8090/';

module.exports = {
  mode: 'development',
  devtool: false,
  // core-js first: the built-ins old TV browsers lack, before your code runs.
  entry: ['core-js/stable', './src/index.js'],
  // webpack's own runtime as ES5 too (Babel only compiles your code and the packages below).
  target: ['web', 'es5'],
  output: { filename: 'main.js', publicPath: devUrl },
  module: {
    rules: [
      {
        test: /\.m?js$/,
        // Compile packages too (the dev server's reload client is modern code), but never core-js.
        exclude: /[\\/]core-js[\\/]/,
        use: 'babel-loader',
      },
    ],
  },
  devServer: {
    host: '127.0.0.1',
    port: 8090,
    hot: true,
    liveReload: false,
    // Requests reach this server without the dev URL's secret in the path: serve from the root.
    devMiddleware: { publicPath: '/' },
    // They arrive with your dev URL's host name, from the TV's page.
    allowedHosts: 'all',
    headers: { 'Access-Control-Allow-Origin': '*' },
    // The reload socket goes through the dev URL too.
    client: { webSocketURL: devUrl.replace(/^http/, 'ws') + 'ws', overlay: false },
  },
};
