export default {
  async fetch(request, env) {
    const url = new URL(request.url);

    // Backend API
    if (url.pathname.startsWith("/api")) {
      url.hostname = env.API_HOST;
      url.port = env.API_PORT;
      return fetch(new Request(url, request));
    }

    // Game websocket
    if (url.pathname.startsWith("/ws")) {
      url.hostname = env.API_HOST;
      url.port = env.API_PORT;
      return fetch(new Request(url, request));
    }

    // Everything else = Flutter web
    return env.ASSETS.fetch(request);
  },
};
