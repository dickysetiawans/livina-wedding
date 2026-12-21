import assert from "node:assert/strict";
import {readFile} from "node:fs/promises";
import Module from "node:module";
import test from "node:test";
import ts from "typescript";
import * as jsx from "react/jsx-runtime";

async function load(path,deps={}) {
 const code=ts.transpileModule(await readFile(new URL(path,import.meta.url),"utf8"),{compilerOptions:{module:ts.ModuleKind.CommonJS,target:ts.ScriptTarget.ES2022,jsx:ts.JsxEmit.ReactJSX}}).outputText;
 const entry=new Module("film-test.cjs");entry.require=name=>name in deps?deps[name]:name==="react/jsx-runtime"?jsx:(()=>{throw Error(name)})();entry._compile(code,"film-test.cjs");return entry.exports;
}
const films=await load("../src/lib/wedding/films.ts");
const nodes=node=>!node||typeof node!=="object"?[]:[node,...[node.props?.children].flat(Infinity).flatMap(nodes)];
const stub=()=>null;
const translate=key=>key;
const slides=[{id:"a",video:"/a.mp4",poster:"/a.webp"},{id:"b",video:"/b.mp4",poster:"/b.webp"}];
async function harness() {
 const states=[],refs=[],effects=[];let stateIndex=0,refIndex=0;
 const component=await load("../src/components/wedding/film/FilmSlider.tsx",{
  react:{useState:initial=>{const n=stateIndex++;if(!(n in states))states[n]=initial;return [states[n],value=>states[n]=typeof value==="function"?value(states[n]):value];},useRef:initial=>{const n=refIndex++;refs[n]??={current:initial};return refs[n];},useId:()=>"film",useEffect:fn=>effects.push(fn)},
  "next-intl":{useTranslations:()=>translate},"next/image":{default:stub},"@/icons":{ChevronLeftIcon:stub,PlayFilmIcon:stub},"@/components/crew/CrewDialog":{default:stub},"@/lib/wedding/films":films,"./FilmSlider.module.css":{default:{}}
 });
 return {states,refs,effects,render:(items=slides)=>{stateIndex=0;refIndex=0;return component.default({slides:items,tone:"dark",title:"Cinta dalam setiap detail"});},renderPlayer:(fn,props)=>{stateIndex=0;refIndex=0;return fn(props);}};
}
test("new published films replace the single legacy film without losing its fallback",()=>{
 const settings={hero_video_id:"old",hero_poster_id:"poster"};
 assert.equal(films.filmSlides({settings})[0].video,"/api/wedding/media/old");
 assert.deepEqual(films.filmSlides({settings:null}),[]);
 assert.equal(films.filmSlides({settings,films:[{id:"new",video_media_id:"v",poster_media_id:"p"}]}).length,1);
 assert.equal(films.filmSlides({settings,films:[{id:"new",video_media_id:"v",poster_media_id:null} ]})[0].poster,"");
});
test("thumbnail slider defers loading video until Play and hides arrows for one film",async()=>{
 const h=await harness();let tree=h.render();
 assert.equal(nodes(tree).some(n=>n.type==="video"),false);
 nodes(tree).find(n=>n.props?.["aria-label"]==="next").props.onClick();
 tree=h.render();assert.ok(nodes(tree).some(n=>n.props?.src==="/b.webp"));
 nodes(tree).find(n=>n.props?.["aria-label"]==="play").props.onClick();
 tree=h.render();assert.equal(h.states[1],true);
 const dialog=nodes(tree).find(n=>n.props?.onClose);dialog.props.onClose();assert.equal(h.states[1],false);
 const single=h.render([slides[0]]);
 assert.equal(nodes(single).some(n=>n.props?.["aria-label"]==="next"),false);
 assert.equal(nodes(single).some(n=>n.props?.["aria-label"]==="navigation"),false);
 assert.equal(h.render([]),null);
});
test("swiping changes slide without opening the player or interfering with vertical scrolling",async()=>{
 const h=await harness();const play=nodes(h.render()).find(n=>n.props?.["aria-label"]==="play");
 const previous=globalThis.window;globalThis.window={getComputedStyle:()=>({direction:"ltr"})};
 try {
  play.props.onPointerDown({clientX:200,clientY:20});play.props.onPointerUp({clientX:100,clientY:25});play.props.onClick();
  assert.equal(h.states[0],1);assert.equal(h.states[1],false);
  play.props.onPointerDown({clientX:200,clientY:20});play.props.onPointerUp({clientX:195,clientY:140});assert.equal(h.states[0],1);
 } finally {globalThis.window=previous;}
});
test("closing the modal stops playback and strict-mode remount restores the source",async()=>{
 const h=await harness();h.states[1]=true;
 const dialog=nodes(h.render()).find(n=>n.props?.onClose);
 const playerElement=dialog.props.children;
 let plays=0,pauses=0,loads=0;
 const video={src:"",play:()=>{plays++;return Promise.resolve();},pause:()=>pauses++,removeAttribute:()=>{video.src="";},load:()=>loads++};
 h.refs[0]={current:video};h.renderPlayer(playerElement.type,playerElement.props);
 let cleanup=h.effects[0]();assert.equal(video.src,"/a.mp4");cleanup();assert.equal(pauses,1);assert.equal(loads,1);
 cleanup=h.effects[0]();assert.equal(video.src,"/a.mp4");assert.equal(plays,2);cleanup();
});
test("slide navigation wraps safely",()=>{assert.equal(films.filmIndex(-1,2),1);assert.equal(films.filmIndex(2,2),0);assert.equal(films.filmIndex(3,0),0);});
