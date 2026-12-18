const express = require('express');
const app = express();
app.disable('x-powered-by');
app.get('/', (req, res) => {
  res.json({ status: 'ok', message: 'Latihan dependensi & build berhasil!', nodeVersion: process.version });
});
if (require.main === module) app.listen(process.env.PORT || 3000);
module.exports = app;
const broken = ;
