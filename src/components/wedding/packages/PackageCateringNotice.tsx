"use client";
import { useTranslations } from "next-intl";
import type { WeddingPackage } from "@/lib/wedding/packages";
export default function PackageCateringNotice({
  item,
  className,
}: {
  item: WeddingPackage;
  className?: string;
}) {
  const t = useTranslations("weddingPackages");
  if (item.package_kind === "non_venue" && item.catering_source === "none")
    return <p className={className}>{t("withoutVenueCatering")}</p>;
  if (item.package_kind !== "all_in" || item.catering_source !== "venue")
    return null;
  return (
    <p className={className}>
      {t("venueIncluded")}
      <br />
      {t("venueCatering")}
      <br />
      <strong>{t("totalPackagePrice")}</strong>
    </p>
  );
}
