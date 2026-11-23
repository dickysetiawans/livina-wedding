import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import Module from "node:module";
import test from "node:test";
import ts from "typescript";
const sql = await readFile(
  new URL("../supabase/seed_complete_catalog.sql", import.meta.url),
  "utf8",
);
const catalog = JSON.parse(sql.split("$catalog$")[1]);
const find = (name) => catalog.find((p) => p.name === name);
test("complete screenshot catalog retains all 187 prices including capacity exceptions", () => {
  assert.equal(catalog.length, 8);
  assert.deepEqual(
    catalog.map((p) => p.variants.length),
    [6, 6, 6, 35, 34, 34, 55, 11],
  );
  assert.equal(catalog.flatMap((p) => p.variants).length, 187);
  assert.equal(find("Bronze Non Venue").variants.at(-1).price, 99500000);
  assert.equal(find("Diamond Non Venue").variants.at(-1).price, 149500000);
  assert.equal(
    find("Hotel & Resto 100 pax").variants.find(
      (v) => v.name === "Swissbell Pondok Indah",
    ).pax,
    150,
  );
  assert.equal(
    find("Hotel & Resto 300 pax").variants.find((v) => v.name === "Kebon Ulin")
      .pax,
    250,
  );
  assert.equal(
    find("All In Package Ruby").variants.find((v) => v.name === "Derich Garden")
      .price,
    77750000,
  );
  assert.equal(
    find("Diamond Gedung Premium").variants.find(
      (v) => v.name === "Calathea Lutea",
    ).pax,
    300,
  );
  assert.equal(
    find("Diamond Gedung Premium").variants.find(
      (v) => v.name === "K-Link Tower",
    ).pax,
    0,
  );
});
test("benefits, catering proportions, vendor upgrades and full booking rules fit database limits", () => {
  const ids = new Set();
  for (const p of catalog) {
    assert.equal(p.price, Math.min(...p.variants.map((v) => v.price)));
    assert.equal(p.vendors.length, 22);
    assert.equal(
      p.vendors.find((v) => v.name === "osamupictures").price,
      4000000,
    );
    assert.equal(
      p.sections.find((s) => s.name === "Mekanisme Booking").benefits.length,
      14,
    );
    for (const row of [p, ...p.sections, ...p.variants]) {
      assert.ok(!ids.has(row.id));
      ids.add(row.id);
    }
    for (const s of p.sections) {
      assert.ok(s.benefits.length > 0 && s.benefits.length <= 50);
      assert.ok(s.benefits.every((x) => x.length > 0 && x.length <= 500));
      assert.ok(s.review_note.length <= 2000);
    }
  }
  assert.ok(
    find("Diamond Non Venue").sections.some(
      (s) => s.name.includes("60%") && s.benefits.includes("Pempek Palembang"),
    ),
  );
  assert.ok(
    find("Bronze Non Venue").sections.some((s) => s.name === "Dessert 50%"),
  );
});
test("PDF keeps final venue, last vendor and cancellation clause in a complete catalog", async () => {
  const code = ts.transpileModule(
    await readFile(
      new URL("../src/lib/wedding/package-pdf.ts", import.meta.url),
      "utf8",
    ),
    {
      compilerOptions: {
        module: ts.ModuleKind.CommonJS,
        target: ts.ScriptTarget.ES2022,
      },
    },
  ).outputText;
  const entry = new Module("catalog-pdf-test.cjs");
  entry.require = Module.createRequire(import.meta.url);
  entry._compile(code, "catalog-pdf-test.cjs");
  const packages = catalog.map((p) => ({
    ...p,
    benefits: [],
    package_kind: p.kind,
    variants: p.variants.map((v) => ({ ...v, venue_name: v.venue || null })),
    vendors: p.vendors.map((v) => ({ ...v, description: null })),
  }));
  const bytes = entry.exports.buildPackagePdf({
    brand: "Livina Wedding",
    label: "Katalog lengkap",
    packages,
  });
  const text = Buffer.from(bytes).toString("ascii");
  for (const anchor of [
    "Graha Marinir",
    "osamupictures",
    "PEMBATALAN SEPIHAK",
    "149.500.000",
    "77750000".replace(/\B(?=(\d{3})+(?!\d))/g, "."),
  ])
    assert.ok(text.includes(anchor), anchor);
  assert.ok((text.match(/\/Type \/Page\b/g) || []).length > 10);
  assert.match(text, /%%EOF/);
});
