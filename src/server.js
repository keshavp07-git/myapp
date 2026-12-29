const { createApp } = require('./app');

const port = process.env.PORT || 3000;
const server = createApp();

server.listen(port, () => console.log(`Listening on port ${port}`));

// Allow `docker stop` to shut the container down cleanly
for (const signal of ['SIGINT', 'SIGTERM']) {
  process.on(signal, () => server.close(() => process.exit(0)));
}
