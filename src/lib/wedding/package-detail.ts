import type {
  PackageSection,
  PackageVariant,
  WeddingPackage,
} from "./packages";
export function isPackageTerm(section: PackageSection) {
  return /booking|ketentuan|notes|syarat|pembayaran|pembatalan/i.test(
    section.name,
  );
}
export function packageBenefitGroups(sections: PackageSection[]) {
  const groups: { id: string; name: string; sections: PackageSection[] }[] = [];
  for (const section of sections.filter((row) => !isPackageTerm(row))) {
    const last = groups.at(-1);
    if (
      last &&
      /catering/i.test(last.name) &&
      /dessert|gubukan|makanan akad/i.test(section.name)
    ) {
      last.sections.push(section);
    } else
      groups.push({ id: section.id, name: section.name, sections: [section] });
  }
  return groups;
}
export function visiblePackageVariants(
  variants: PackageVariant[],
  search: string,
  pax: string,
  region: string,
) {
  const query = search.trim().toLocaleLowerCase("id-ID");
  return variants.filter(
    (row) =>
      (!pax || String(row.pax) === pax) &&
      (!region || row.region === region) &&
      `${row.name} ${row.venue_name ?? ""} ${row.region ?? ""}`
        .toLocaleLowerCase("id-ID")
        .includes(query),
  );
}
export function selectedPackageOffer(
  item: WeddingPackage,
  variant: PackageVariant | null,
): WeddingPackage {
  if (!variant) return item;
  return {
    ...item,
    name: `${item.name} / ${variant.venue_name || variant.name}${variant.pax ? ` / ${variant.pax} pax` : ""}`,
    price: variant.price,
    price_from: false,
    benefits: [...item.benefits, ...(variant.notes ? [variant.notes] : [])],
  };
}
export function packageMoney(price: number) {
  return new Intl.NumberFormat("id-ID", {
    style: "currency",
    currency: "IDR",
    maximumFractionDigits: 0,
  }).format(price);
}
