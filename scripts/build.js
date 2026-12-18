const fs = require('node:fs');
const {createHash} = require('node:crypto');
const source = fs.readFileSync('index.js');
fs.mkdirSync('dist', {recursive:true});
fs.writeFileSync('dist/index.js',source);
fs.writeFileSync('dist/SHA256SUMS',createHash('sha256').update(source).digest('hex') + '  index.js\n');
