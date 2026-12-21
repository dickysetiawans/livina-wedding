// Run from repository root: node backend-go/scripts/sync-modules.cjs
// Build-time tool only; backend runtime is Go, not Node.
const fs=require("node:fs"),ts=require("typescript"),Module=require("node:module");
function load(file,deps={}) {const m=new Module(file);m.require=n=>deps[n]||(()=>{throw Error(n)})();m._compile(ts.transpileModule(fs.readFileSync(file,"utf8"),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText,file);return m.exports;}
const wa=load("src/lib/wedding/whatsapp.ts"),{modules}=load("src/lib/admin/modules.ts",{"@/lib/wedding/whatsapp":wa});
const out=Object.fromEntries(Object.entries(modules).map(([key,m])=>[m.table,{key,permission:m.permission,adminOnly:!!m.adminOnly,fields:m.fields.filter(f=>!f.createOnly).map(f=>f.key)}]));
out.team_members={key:"crew",permission:"team_members",adminOnly:false,fields:["name","position_id","is_founder","biography","photo_media_id","sort_order","status"]};
fs.writeFileSync("backend-go/internal/app/modules.json",JSON.stringify(out,null,2)+"\n");
