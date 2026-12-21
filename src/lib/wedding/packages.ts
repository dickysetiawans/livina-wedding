export interface PackageSection {
  id: string;
  name: string;
  benefits: string[];
}
export interface PackageVariant {
  id: string;
  name: string;
  pax: number;
  price: number;
  notes: string | null;
  venue_name: string | null;
  region: string | null;
}
export interface PackageVendor {
  photo_media_id?: string | null;
  id: string;
  name: string;
  category: string;
  instagram: string | null;
  description: string | null;
  is_included: boolean;
  price: number;
  notes: string | null;
}
export interface PackageCategory {
  id: string;
  name: string;
  has_subcategories: boolean;
  sort_order: number;
}
export interface PackageSubcategory {
  id: string;
  category_id: string;
  name: string;
  sort_order: number;
}
export interface PackageImage {
  id: string;
  name: string;
  photo_media_id: string;
  caption: string | null;
}
export interface WeddingPackage {
  summary_benefits?: string[];
  service_scope?: "full" | "wo_only";
  catering_source?: "unspecified" | "venue" | "package" | "none" | null;
  sections?: PackageSection[];
  variants?: PackageVariant[];
  vendors?: PackageVendor[];
  service_id?: string | null;
  background_media_id?: string | null;
  photos?: PackageImage[];
  id: string;
  name: string;
  category_id: string;
  subcategory_id: string | null;
  package_kind: "all_in" | "non_venue";
  price: number;
  price_from?: boolean;
  benefits: string[];
  sort_order: number;
}
export interface PackagePhoto {
  id: string;
  name: string;
  category_id: string;
  subcategory_id: string | null;
  photo_media_id: string;
  caption: string | null;
  sort_order: number;
}
export interface PackageCatalog {
  categories: PackageCategory[];
  subcategories: PackageSubcategory[];
  packages: WeddingPackage[];
  gallery: PackagePhoto[];
}
export const emptyCatalog: PackageCatalog = {
  categories: [],
  subcategories: [],
  packages: [],
  gallery: [],
};
export function packageSelection(
  catalog: PackageCatalog,
  categoryId: string | null,
  subcategoryId: string | null,
  kind: string,
) {
  const ordered = <T extends { sort_order: number; id: string }>(rows: T[]) =>
    [...rows].sort(
      (a, b) => a.sort_order - b.sort_order || a.id.localeCompare(b.id),
    );
  const categories = ordered(catalog.categories).filter(
    (category) =>
      catalog.packages.some((row) => row.category_id === category.id) ||
      catalog.gallery.some((row) => row.category_id === category.id),
  );
  const category =
    categories.find((row) => row.id === categoryId) || categories[0] || null;
  const subcategories = category?.has_subcategories
    ? ordered(catalog.subcategories).filter(
        (row) =>
          row.category_id === category.id &&
          (catalog.packages.some((item) => item.subcategory_id === row.id) ||
            catalog.gallery.some((item) => item.subcategory_id === row.id)),
      )
    : [];
  const subcategory =
    subcategories.find((row) => row.id === subcategoryId) ||
    subcategories[0] ||
    null;
  const matches = (row: {
    category_id: string;
    subcategory_id: string | null;
  }) =>
    row.category_id === category?.id &&
    row.subcategory_id === (subcategory?.id ?? null);
  const kinds = ["all_in", "non_venue"].filter((value) =>
    catalog.packages.some((row) => matches(row) && row.package_kind === value),
  );
  const selectedKind = kinds.includes(kind) ? kind : kinds[0] || "all_in";
  return {
    categories,
    category,
    subcategories,
    subcategory,
    kinds,
    kind: selectedKind,
    packages: ordered(
      catalog.packages.filter(
        (row) => matches(row) && row.package_kind === selectedKind,
      ),
    ),
    gallery: ordered(catalog.gallery.filter(matches)),
  };
}

export function packageCoverage(item: WeddingPackage) {
  if (item.service_scope === "wo_only") return "wo_only";
  return item.package_kind === "non_venue" && item.catering_source === "none"
    ? "without_catering"
    : item.package_kind;
}
export function packageBrowseSelection(
  catalog: PackageCatalog,
  categoryId: string | null,
  subcategoryId: string | null,
  coverage: string,
) {
  const base = packageSelection(catalog, categoryId, subcategoryId, "all_in");
  const packages = catalog.packages
    .filter(
      (p) =>
        p.category_id === base.category?.id &&
        p.subcategory_id === (base.subcategory?.id ?? null),
    )
    .sort((a, b) => a.sort_order - b.sort_order || a.id.localeCompare(b.id));
  const kinds = ["all_in", "non_venue", "without_catering", "wo_only"].filter(
    (k) => packages.some((p) => packageCoverage(p) === k),
  );
  const kind = kinds.includes(coverage) ? coverage : "all";
  return {
    ...base,
    kinds,
    kind,
    packages:
      kind === "all"
        ? packages
        : packages.filter((p) => packageCoverage(p) === kind),
  };
}

export function packageCoverageKey(item: WeddingPackage) {
  const coverage = packageCoverage(item);
  return coverage === "all_in"
    ? "coverageAllIn"
    : coverage === "without_catering"
      ? "coverageWithoutCatering"
      : coverage === "wo_only"
        ? "coverageWo"
        : "coverageNonVenue";
}
export function packageCardBenefits(item: WeddingPackage) {
  if (item.summary_benefits?.length) return item.summary_benefits;
  const sections = (item.sections ?? []).filter(
    (s) =>
      !/booking|ketentuan|notes|syarat|pembayaran|pembatalan|tambahan opsional/i.test(
        s.name,
      ),
  );
  if (item.service_scope === "wo_only")
    return (sections[0]?.benefits ?? item.benefits).slice(0, 8);
  if (sections.length)
    return sections
      .slice(0, 6)
      .map((s) =>
        /dekorasi/i.test(s.name) ? s.benefits[0] || s.name : s.name,
      );
  return item.benefits.slice(0, 6);
}
