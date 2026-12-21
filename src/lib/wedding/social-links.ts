export interface PublicSocialLink {
  id: string;
  platform: string;
  label: string;
  url: string;
}
export function configuredSocialLinks(
  settings: { instagram_username?: string | null } | null,
  links: PublicSocialLink[],
): PublicSocialLink[] {
  if (!settings || !Object.hasOwn(settings, "instagram_username")) return links;
  const remaining = links.filter((l) => l.platform !== "instagram");
  const handle = (settings.instagram_username || "").trim().replace(/^@/, "");
  return /^[a-zA-Z0-9._]{1,30}$/.test(handle)
    ? [
        ...remaining,
        {
          id: "site-instagram",
          platform: "instagram",
          label: `@${handle}`,
          url: `https://www.instagram.com/${handle}/`,
        },
      ]
    : remaining;
}
