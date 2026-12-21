import type { SessionContext } from "@/lib/crew/types";
// Role admin sistem pada SQL memiliki seluruh izin, termasuk ketika sebuah
// baris katalog belum di-seed. Ini menyelaraskan UI dengan otorisasi SQL.
export function withAdminPermissions(context: SessionContext): SessionContext {
  if (context.user.role !== "admin") return context;
  const permissions = [...context.permissions];
  for (const area of [
    "users",
    "roles",
    "permissions",
    "role_permissions",
    "team_members",
    "testimonials",
    "services",
    "site_settings",
    "social_links",
    "media",
    "templates",
    "events",
    "positions",
    "venues",
    "vendors",
    "vendor_photos",
    "films",
    "gallery_items",
    "package_sections",
    "package_variants",
    "package_vendors",
    "packages",
    "package_categories",
    "package_subcategories",
    "package_gallery",
    "package_photos",
  ])
    for (const action of ["read", "create", "update", "delete", "publish"])
      permissions.push(`${area}.${action}`);
  return { ...context, permissions: [...new Set(permissions)] };
}
