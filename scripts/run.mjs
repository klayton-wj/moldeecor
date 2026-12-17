import fs from 'node:fs';
const UA={'user-agent':'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36','accept-language':'pt-BR,pt;q=0.9'};
fs.mkdirSync('saida',{recursive:true});
const urls=['https://www.casadabebida.com.br/robots.txt','https://www.casadabebida.com.br/sitemap.xml','https://www.casadabebida.com.br/licor/','https://www.casadabebida.com.br/licor/?pagina=2','https://www.casadabebida.com.br/licor/?page=2','https://www.casadabebida.com.br/'];
let i=0;for(const u of urls){try{const r=await fetch(u,{headers:UA});const t=await r.text();fs.writeFileSync(`saida/${i}.txt`,`${u}\n${r.status}\n${t}`);console.log(u,r.status,t.length)}catch(e){console.log(u,'ERRO',e.message)}i++}
