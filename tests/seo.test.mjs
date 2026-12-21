import assert from 'node:assert/strict';import {readFile} from 'node:fs/promises';import Module from 'node:module';import test from 'node:test';import ts from 'typescript';
async function load(path,deps={}){const code=ts.transpileModule(await readFile(new URL(path,import.meta.url),'utf8'),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText;const entry=new Module('seo-test.cjs');entry.require=name=>deps[name];entry._compile(code,'seo-test.cjs');return entry.exports;}
const seo=await load('../src/lib/wedding/seo.ts');const content={hero:{brand_name:'Livina Wedding',hero_subtitle:'Wedding Organizer Jakarta'},settings:{contact_email:'livina@example.com'},social_links:[{url:'https://instagram.com/livina'},{url:'javascript:alert(1)'}]};const copy={brand:'Livina Wedding',title:'{brand} | Wedding Organizer',description:'Layanan dan paket pernikahan.'};
test('canonical dan metadata berbagi domain produksi; halaman kosong tidak diindeks',()=>{const meta=seo.publicMetadata(content,copy);assert.equal(meta.alternates.canonical,'https://livinawedding.vercel.app/');assert.match(meta.title,/Livina Wedding/);assert.equal(meta.robots.index,true);assert.equal(meta.openGraph.url,meta.alternates.canonical);assert.equal(seo.publicMetadata({...content,settings:null},copy).robots.index,false);});
test('JSON-LD tidak memuat rating/alamat fiktif atau dapat menutup script HTML',()=>{const identity=seo.siteIdentity(content);assert.equal(identity['@graph'][0]['@type'],'Organization');assert.deepEqual(identity['@graph'][0].sameAs,['https://instagram.com/livina']);assert.equal(identity['@graph'][0].address,undefined);assert.equal(identity['@graph'][0].aggregateRating,undefined);const encoded=seo.safeJsonLd({name:'</script><script>alert(1)</script>'});assert.equal(encoded.includes('<'),false);assert.equal(JSON.parse(encoded).name,'</script><script>alert(1)</script>');});
test('sitemap hanya domain utama dan robots memisahkan endpoint privat',async()=>{const sitemap=await load('../src/app/sitemap.ts',{'@/lib/wedding/seo':seo});assert.deepEqual(sitemap.default(),[{url:'https://livinawedding.vercel.app/'}]);const robots=await load('../src/app/robots.ts',{'@/lib/wedding/seo':seo});assert.equal(robots.default().sitemap,'https://livinawedding.vercel.app/sitemap.xml');assert.ok(robots.default().rules.disallow.includes('/admin'));assert.equal(robots.default().rules.disallow.includes('/style-1'),false);});


test('admin identity config overrides search title and description without altering the hero',()=>{
 const configured={...content,settings:{...content.settings,seo_site_name:'Livina',seo_title:'Judul Google pilihan admin',seo_description:'Deskripsi Google pilihan admin'}};
 const meta=seo.publicMetadata(configured,copy);
 assert.equal(meta.title,'Judul Google pilihan admin');assert.equal(meta.description,'Deskripsi Google pilihan admin');
 assert.equal(meta.openGraph.siteName,'Livina');assert.equal(meta.icons.icon[0].sizes,'96x96');
 assert.equal(seo.siteIdentity(configured)['@graph'][1].name,'Livina');
 assert.equal(configured.hero.hero_subtitle,'Wedding Organizer Jakarta');
});

test('Instagram configuration produces only an Instagram handle URL and can be cleared',async()=>{
 const {configuredSocialLinks}=await load('../src/lib/wedding/social-links.ts');
 const old=[{id:'old',platform:'instagram',url:'https://instagram.com/old',label:'old'},{id:'fb',platform:'facebook',url:'https://facebook.com/livina',label:'FB'}];
 assert.deepEqual(configuredSocialLinks({},old),old);
 assert.equal(configuredSocialLinks({instagram_username:'@Livina_Wedding'},old).find(r=>r.platform==='instagram').url,'https://www.instagram.com/Livina_Wedding/');
 assert.equal(configuredSocialLinks({instagram_username:null},old).some(r=>r.platform==='instagram'),false);
 assert.equal(configuredSocialLinks({instagram_username:'javascript:alert(1)'},old).some(r=>r.platform==='instagram'),false);
});


test('favicon serves a square PNG from the configured public icon, with a working fallback',async()=>{
 const sharp=(await import('sharp')).default;
 const fs=await import('node:fs/promises');const path=(await import('node:path')).default;
 const image=await sharp({create:{width:160,height:80,channels:4,background:{r:180,g:20,b:20,alpha:1}}}).webp().toBuffer();
 let configured=true;let publicIcon=true;let downloads=0;
 const route=await load('../src/app/api/wedding/favicon/route.ts',{
  'node:fs/promises':fs,'node:path':{default:path},sharp:{default:sharp},
  '@/lib/crew/public':{publicConfigured:true,publicRpc:async()=>({settings:configured?{favicon_media_id:'icon'}:null,media:publicIcon?[{id:'icon',kind:'image',storage_path:'icon.webp'}]:[]}),publicPhotoUrl:async()=> 'https://storage.example/icon.webp'}
 });
 const previous=globalThis.fetch;globalThis.fetch=async()=>{downloads++;return new Response(image);};
 try {
  const response=await route.GET();const meta=await sharp(Buffer.from(await response.arrayBuffer())).metadata();
  assert.equal(response.headers.get('content-type'),'image/png');assert.equal(meta.width,96);assert.equal(meta.height,96);assert.equal(downloads,1);
  configured=false;publicIcon=false;
  const fallback=await route.GET();assert.equal(fallback.status,200);assert.equal((await sharp(Buffer.from(await fallback.arrayBuffer())).metadata()).width,96);assert.equal(downloads,1);
 } finally {globalThis.fetch=previous;}
});
