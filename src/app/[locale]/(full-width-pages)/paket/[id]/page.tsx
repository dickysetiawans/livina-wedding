import { cache } from "react";
import { notFound } from "next/navigation";
import { getTranslations, setRequestLocale } from "next-intl/server";
import { weddingPageContent } from "@/lib/wedding/page-content";
import { activeTemplate } from "@/lib/wedding/template";
import PackageDetails from "@/components/wedding/packages/PackageDetails";
import { siteUrl } from "@/lib/wedding/seo";
export const dynamic = "force-dynamic";
const packageContent = cache(async (id: string) => {
  const { data } = await weddingPageContent();
  const catalog = data.package_catalog;
  const item = catalog?.packages.find((row) => row.id === id);
  if (!item || !catalog) notFound();
  return { data, catalog, item };
});
interface Props {
  params: Promise<{ locale: string; id: string }>;
  searchParams: Promise<{ style?: string; from?: string }>;
}
export async function generateMetadata({ params }: Props) {
  const { id } = await params;
  const { item } = await packageContent(id);
  const t = await getTranslations("weddingPackages");
  return {
    robots: { index: true, follow: true },
    title: `${item.name} | Livina Wedding`,
    description: t("detailMeta", { name: item.name }),
    alternates: { canonical: `${siteUrl}/paket/${item.id}` },
  };
}
export default async function PackagePage({ params, searchParams }: Props) {
  const { locale, id } = await params;
  setRequestLocale(locale);
  const [{ data, catalog, item }, query] = await Promise.all([
    packageContent(id),
    searchParams,
  ]);
  const template =
    query.style === "style-1" || query.style === "style-2"
      ? query.style
      : await activeTemplate();
  const backHref =
    (query.from === "style-1" || query.from === "style-2"
      ? `/${query.from}`
      : "/") + "#packages";
  return (
    <PackageDetails
      item={item}
      catalog={catalog}
      settings={data.settings}
      tone={template === "style-2" ? "light" : "dark"}
      backHref={backHref}
    />
  );
}
