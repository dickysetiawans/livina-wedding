import assert from "node:assert/strict";
import {readFile} from "node:fs/promises";
import Module from "node:module";
import test from "node:test";
import ts from "typescript";
import * as jsx from "react/jsx-runtime";
async function load(path,deps={}) {
 const code=ts.transpileModule(await readFile(new URL(path,import.meta.url),"utf8"),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022,jsx:ts.JsxEmit.ReactJSX}}).outputText;
 const entry=new Module("gallery-test.cjs");entry.require=name=>name in deps?deps[name]:name==="react/jsx-runtime"?jsx:(()=>{throw Error(name)})();entry._compile(code,"gallery-test.cjs");return entry.exports;
}
const nodes=n=>!n||typeof n!=="object"?[]:[n,...[n.props?.children].flat(Infinity).flatMap(nodes)];
const packages=await load("../src/lib/wedding/packages.ts");
const whatsapp=await load("../src/lib/wedding/whatsapp.ts");
const config=await load("../src/lib/admin/modules.ts",{"@/lib/wedding/whatsapp":whatsapp});
const uuid="12345678-1234-4234-8234-123456789abc";
test("gallery media kinds enforce exclusive inputs and remain draft by default",()=>{
 const base={...config.emptyValues("gallery_items"),name:"Internal name"};
 assert.equal(base.kind,"image");assert.equal(base.status,"draft");
 assert.equal(config.validateAdminValues("gallery_items",base).photo_media_id,"required");
 assert.deepEqual(config.validateAdminValues("gallery_items",{...base,photo_media_id:uuid}),{});
 assert.deepEqual(config.validateAdminValues("gallery_items",{...base,kind:"video",video_media_id:uuid}),{});
 assert.equal(config.validateAdminValues("gallery_items",{...base,kind:"video",photo_media_id:uuid,video_media_id:uuid}).photo_media_id,"invalid");
});
test("package summaries use configured highlights and retain full detail data",()=>{
 const item={package_kind:"all_in",benefits:["Fallback"],sections:[{name:"Makeup & Busana",benefits:["Makeup akad CPW","Busana akad"]},{name:"Dekorasi",benefits:["Backdrop maksimal 6 meter"]},{name:"Mekanisme Booking",benefits:["DP 25%"]}]};
 assert.deepEqual(packages.packageCardBenefits(item),["Makeup & Busana","Backdrop maksimal 6 meter"]);
 assert.deepEqual(packages.packageCardBenefits({...item,summary_benefits:["Custom highlight"]}),["Custom highlight"]);
 assert.equal(item.sections[0].benefits.length,2);
 assert.equal(packages.packageCoverageKey({...item,service_scope:"wo_only"}),"coverageWo");
 assert.equal(packages.packageCoverageKey({...item,package_kind:"non_venue",catering_source:"none"}),"coverageWithoutCatering");
});
test("gallery tabs start with five each, retain independent pagination and close dialogs",async()=>{
 const state=[];let cursor=0;
 const stub=()=>null;
 const component=await load("../src/components/wedding/gallery/GalleryShowcase.tsx",{
 react:{useState:initial=>{const n=cursor++;if(!(n in state))state[n]=initial;return [state[n],next=>state[n]=typeof next==="function"?next(state[n]):next];}},
 "next-intl":{useTranslations:()=>key=>key},"next/image":{default:stub},"@/icons":{PlayFilmIcon:stub},"@/components/crew/CrewDialog":{default:stub},"@/components/wedding/film/FilmSlider":{FilmPlayer:stub},"./GalleryShowcase.module.css":{default:{}}
 });
 const items=[...Array.from({length:11},(_,i)=>({id:`p${i}`,kind:"image",media_id:`p${i}`})),...Array.from({length:7},(_,i)=>({id:`v${i}`,kind:"video",media_id:`v${i}`}))];
 const render=()=>{cursor=0;return component.default({items,tone:"dark"});};
 const count=(tree,key)=>nodes(tree).filter(n=>n.props?.["aria-label"]===key).length;
 let tree=render();assert.equal(count(tree,"openPhoto"),5);
 nodes(tree).find(n=>n.type==="button"&&n.props.children==="more").props.onClick();tree=render();assert.equal(count(tree,"openPhoto"),10);
 nodes(tree).find(n=>n.type==="button"&&n.key==="video").props.onClick();tree=render();assert.equal(count(tree,"openVideo"),5);
 nodes(tree).find(n=>n.props?.["aria-label"]==="openVideo").props.onClick();tree=render();const dialog=nodes(tree).find(n=>n.props?.onClose);assert.ok(dialog);dialog.props.onClose();assert.equal(state[2],null);
 nodes(tree).find(n=>n.type==="button"&&n.key==="image").props.onClick();assert.equal(count(render(),"openPhoto"),10);
});
