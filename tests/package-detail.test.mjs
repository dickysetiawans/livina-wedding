import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import Module from "node:module";
import test from "node:test";
import ts from "typescript";
import * as jsx from "react/jsx-runtime";
async function load(path, deps = {}) {
  const code = ts.transpileModule(
    await readFile(new URL(path, import.meta.url), "utf8"),
    {
      compilerOptions: {
        module: ts.ModuleKind.CommonJS,
        target: ts.ScriptTarget.ES2022,
        jsx: ts.JsxEmit.ReactJSX,
      },
    },
  ).outputText;
  const entry = new Module("package-detail-test.cjs");
  entry.require = (name) =>
    name in deps
      ? deps[name]
      : name === "react/jsx-runtime"
        ? jsx
        : (() => {
            throw Error(name);
          })();
  entry._compile(code, "package-detail-test.cjs");
  return entry.exports;
}
const lib = await load("../src/lib/wedding/package-detail.ts");
const seed = JSON.parse(
  (
    await readFile(
      new URL("../supabase/seed_complete_catalog.sql", import.meta.url),
      "utf8",
    )
  ).split("$catalog$")[1],
);
const nodes = (node) =>
  !node || typeof node !== "object"
    ? []
    : [node, ...[node.props?.children].flat(Infinity).flatMap(nodes)];
test("benefit panels retain every seeded section and catering submenu without mixing booking", () => {
  for (const item of seed) {
    const groups = lib.packageBenefitGroups(item.sections);
    const terms = item.sections.filter(lib.isPackageTerm);
    const all = [...groups.flatMap((g) => g.sections), ...terms];
    assert.equal(all.length, item.sections.length);
    assert.deepEqual(
      new Set(all.map((s) => s.id)),
      new Set(item.sections.map((s) => s.id)),
    );
  }
  const bronze = lib.packageBenefitGroups(seed[0].sections);
  const catering = bronze.find((g) => g.name === "Catering Tipe Bronze");
  assert.deepEqual(
    catering.sections.map((s) => s.name),
    [
      "Catering Tipe Bronze",
      "Dessert 50%",
      "Gubukan 60% dari total pax (pilihan)",
      "Makanan akad (pilih salah satu)",
    ],
  );
});
test("venue filters combine query, exact pax and region including unknown capacity", () => {
  const variants = seed
    .find((p) => p.name === "All In Package Ruby")
    .variants.map((v) => ({ ...v, venue_name: v.venue }));
  assert.equal(
    lib.visiblePackageVariants(
      variants,
      "  derich  ",
      "300",
      "Depok, Tangerang & Tangsel",
    ).length,
    1,
  );
  assert.equal(
    lib.visiblePackageVariants(variants, "derich", "500", "").length,
    0,
  );
  assert.equal(lib.visiblePackageVariants(variants, "", "", "").length, 55);
  assert.ok(
    lib.visiblePackageVariants(seed.at(-1).variants, "", "0", "").length > 0,
  );
});
test("selected offering sends exact venue, capacity and price without modifying catalog", () => {
  const item = {
    ...seed[0],
    benefits: ["Vendor lengkap"],
    package_kind: "non_venue",
  };
  const variant = { ...item.variants[1], venue_name: "Venue pilihan" };
  const selected = lib.selectedPackageOffer(item, variant);
  assert.equal(selected.price, 64750000);
  assert.equal(selected.price_from, false);
  assert.match(selected.name, /Venue pilihan.*400 pax/);
  assert.equal(item.price, 59500000);
  assert.equal(lib.selectedPackageOffer(item, null), item);
});
test("detail link keeps the source theme and uses same-tab navigation for all entry points", async () => {
  const Link = () => null;
  const styles = new Proxy({}, { get: (_, name) => name });
  let pathname = "/";
  const component = await load(
    "../src/components/wedding/packages/PackageOffer.tsx",
    {
      "@/i18n/navigation": { Link, usePathname: () => pathname },
      "next/image": { default: () => null },
      "next-intl": { useTranslations: () => (key) => key },
      "@/lib/wedding/packages": await load("../src/lib/wedding/packages.ts"),
      "@/lib/wedding/package-inquiry": { shortPrice: (n) => String(n) },
      "./PackageShowcase.module.css": { default: styles },
      "./PackageCateringNotice": { default: () => null },
    },
  );
  for (const source of ["/", "/style-1", "/style-2"]) {
    pathname = source;
    const tone = source === "/style-2" ? "light" : "dark";
    const tree = component.default({
      item: { ...seed[0], benefits: [] },
      tone,
    });
    const link = nodes(tree).find((n) => n.type === Link);
    assert.equal(link.props.href.pathname, `/paket/${seed[0].id}`);
    assert.equal(
      link.props.href.query.from,
      source === "/" ? "home" : source.slice(1),
    );
    assert.equal(link.props.target, undefined);
    assert.equal(
      link.props.href.query.style,
      tone === "light" ? "style-2" : "style-1",
    );
  }
});

test("catering confirmation is shown only for All In offers explicitly supplied by venue", async () => {
  const component = await load(
    "../src/components/wedding/packages/PackageCateringNotice.tsx",
    { "next-intl": { useTranslations: () => (key) => key } },
  );
  const item = { package_kind: "all_in", catering_source: "venue" };
  const text = JSON.stringify(component.default({ item }));
  for (const label of ["venueIncluded", "venueCatering", "totalPackagePrice"])
    assert.ok(text.includes(label));
  for (const source of [undefined, null, "unspecified", "package"])
    assert.equal(
      component.default({ item: { ...item, catering_source: source } }),
      null,
    );
  assert.equal(
    component.default({ item: { ...item, package_kind: "non_venue" } }),
    null,
  );
  const choice = lib.selectedPackageOffer(
    { ...seed[0], ...item, benefits: [] },
    {
      id: "cordela",
      name: "Cordela",
      venue_name: "Hotel Cordela Senen",
      pax: 100,
      price: 53850000,
      notes: null,
      region: null,
    },
  );
  assert.equal(choice.price, 53850000);
  assert.equal(choice.catering_source, "venue");
});


test("summary benefits exclude repeated service lines without hiding different quantities", () => {
 const item={benefits:["Cakupan WO", "6 professional crew", "Rundown & follow up vendor", "8 professional crew", "Layanan tambahan asli"],
 sections:[{id:"s",name:"Cakupan WO",benefits:["6 Professional Crew", "Rundown & follow-up vendor"]}]};
 assert.deepEqual(lib.additionalPackageBenefits(item),["8 professional crew","Layanan tambahan asli"]);
});
test("package browsing separates no-catering offers without changing their stored kind", async () => {
 const {packageBrowseSelection}=await load("../src/lib/wedding/packages.ts");
 const item={id:"a",name:"Hotel",category_id:"c",subcategory_id:null,sort_order:0,package_kind:"all_in",catering_source:"venue"};
 const catalog={categories:[{id:"c",name:"Nasional",has_subcategories:false,sort_order:0}],subcategories:[],gallery:[],packages:[item,
 {...item,id:"b",name:"Bronze",package_kind:"non_venue",catering_source:"package"},
 {...item,id:"d",name:"Minimalis",package_kind:"non_venue",catering_source:"none"}]};
 assert.equal(packageBrowseSelection(catalog,null,null,"all").packages.length,3);
 assert.deepEqual(packageBrowseSelection(catalog,"c",null,"without_catering").packages.map(p=>p.id),["d"]);
 assert.deepEqual(packageBrowseSelection(catalog,"c",null,"non_venue").packages.map(p=>p.id),["b"]);
 assert.equal(catalog.packages[2].package_kind,"non_venue");
});
