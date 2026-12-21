import assert from "node:assert/strict";
import {readFile} from "node:fs/promises";
import Module from "node:module";
import test from "node:test";
import ts from "typescript";
async function load(path,deps={}) {const code=ts.transpileModule(await readFile(new URL(path,import.meta.url),"utf8"),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022}}).outputText;const m=new Module("provider-test.cjs");m.require=n=>n in deps?deps[n]:(()=>{throw Error(n)})();m._compile(code,"provider-test.cjs");return m.exports;}
const previous={...process.env},fetchOriginal=globalThis.fetch;
test.afterEach(()=>{process.env= {...previous};globalThis.fetch=fetchOriginal;});
test("Go public and authenticated requests select only the configured Go origin",async()=>{
 process.env.NEXT_PUBLIC_BACKEND_PROVIDER="go";process.env.NEXT_PUBLIC_GO_API_URL="https://go.example.test";process.env.NEXT_PUBLIC_SUPABASE_URL="https://supabase.example.test";
 const calls=[];globalThis.fetch=async(url,init)=>{calls.push({url:String(url),init});return Response.json({signedURL:"/object/go-read/example"});};
 const pub=await load("../src/lib/crew/public.ts",{"server-only":{}});assert.equal(pub.publicConfigured,true);await pub.publicRpc("public_content");assert.equal(await pub.publicPhotoUrl("owner/media/photo.webp"),"https://go.example.test/storage/v1/object/go-read/example");
 const auth=await load("../src/lib/auth/server.ts",{"server-only":{},"next/headers":{cookies:()=>({})},react:{cache:fn=>fn}});assert.equal(auth.authConfigured,true);await auth.supabaseFetch("auth/v1/user","opaque-session");assert.ok(calls.every(c=>c.url.startsWith("https://go.example.test/")));assert.equal(calls[2].init.headers.Authorization,"Bearer opaque-session");
});
test("missing Go URL and unknown providers never fall back to Supabase",async()=>{
 process.env.NEXT_PUBLIC_SUPABASE_URL="https://supabase.example.test";process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY="test-public";let calls=0;globalThis.fetch=async()=>{calls++;throw Error("must not fetch");};
 for(const provider of ["go","typo"]){process.env.NEXT_PUBLIC_BACKEND_PROVIDER=provider;delete process.env.NEXT_PUBLIC_GO_API_URL;const pub=await load("../src/lib/crew/public.ts",{"server-only":{}});assert.equal(pub.publicConfigured,false);await pub.publicCrew();}assert.equal(calls,0);
});
test("Supabase remains the default provider",async()=>{
 delete process.env.NEXT_PUBLIC_BACKEND_PROVIDER;process.env.NEXT_PUBLIC_SUPABASE_URL="https://supabase.example.test";process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY="test-public";globalThis.fetch=async url=>{assert.equal(String(url),"https://supabase.example.test/rest/v1/rpc/public_content");return Response.json({});};const pub=await load("../src/lib/crew/public.ts",{"server-only":{}});assert.equal(pub.publicConfigured,true);await pub.publicRpc("public_content");
});
