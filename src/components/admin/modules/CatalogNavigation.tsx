"use client";
import { Link } from "@/i18n/navigation";
import { useTranslations } from "next-intl";
import type { ModuleCode } from "@/lib/admin/modules";
const catalogModules: ModuleCode[] = [
  "packages",
  "package_sections",
  "package_variants",
  "package_vendors",
  "package_photos",
  "venues",
  "vendors",
];
export default function CatalogNavigation({
  module,
  permissions,
  packageId,
}: {
  module: ModuleCode;
  permissions: string[];
  packageId?: string;
}) {
  const t = useTranslations("management");
  if (!catalogModules.includes(module)) return null;
  return (
    <nav aria-label={t("catalogNavigation")} className="flex flex-wrap gap-2">
      {catalogModules
        .filter((code) => permissions.includes(`${code}.read`))
        .map((code) => (
          <Link
            key={code}
            href={{
              pathname: `/admin/${code}`,
              query:
                packageId &&
                [
                  "package_sections",
                  "package_variants",
                  "package_vendors",
                  "package_photos",
                ].includes(code)
                  ? { package_id: packageId }
                  : {},
            }}
            aria-current={code === module ? "page" : undefined}
            className={
              code === module
                ? "rounded-full bg-brand-600 px-4 py-2 text-sm text-white dark:bg-brand-500"
                : "rounded-full border border-gray-300 px-4 py-2 text-sm text-gray-700 dark:border-gray-700 dark:text-gray-200"
            }
          >
            {t(`modules.${code}`)}
          </Link>
        ))}
    </nav>
  );
}
