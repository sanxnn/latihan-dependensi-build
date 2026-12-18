const fs = require('node:fs');
const {createHash} = require('node:crypto');
function walk(dir) {
  for (const entry of fs.readdirSync(dir,{withFileTypes:true}).sort((a,b)=>a.name < b.name ? -1 : 1)) {
    const file = dir+'/'+entry.name;
    if(entry.isDirectory()) walk(file);
    if(entry.isFile()) console.log(createHash('sha256').update(fs.readFileSync(file)).digest('hex')+'  '+file);
  }
}
walk('node_modules');
