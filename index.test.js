const test = require('node:test');
const assert = require('node:assert/strict');
const app = require('./index');
test('GET / returns application status and runtime', async (t) => {
  const server = app.listen(0, '127.0.0.1');
  await require('node:events').once(server, 'listening');
  t.after(() => server.close());
  const url = 'http://127.0.0.1:' + server.address().port;
  const res = await fetch(url);
  assert.equal(res.status, 200);
  assert.deepEqual(await res.json(), { status: 'ok', message: 'Latihan dependensi & build berhasil!', nodeVersion: process.version });
  assert.equal((await fetch(url + '/missing')).status, 404);
});
