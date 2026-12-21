import "server-only";
import { configuredSocialLinks } from "./social-links";
import { emptyCatalog, type PackageCatalog } from "./packages";
import type { WhatsAppContact } from "./whatsapp";
import { publicConfigured, publicRpc } from "@/lib/crew/public";
import type { PublicCrewMember } from "@/lib/crew/types";
export interface WeddingService {
  id: string;
  title: string;
  description: string;
  highlight: string | null;
}
export interface TestimonialCrewMember {
  id: string;
  crew_id: string;
  name: string;
  position_name: string;
  photo_media_id: string | null;
  video_media_id: string | null;
}
export interface WeddingTestimonial {
  crew_assignments?: TestimonialCrewMember[];
  created_at?: string;
  event_id?: string | null;
  event_name?: string | null;
  event_sort_order?: number | null;
  id: string;
  couple_name: string;
  venue: string;
  excerpt: string;
  photo_media_id: string | null;
  photo_url?: string | null;
  full_review?: string;
  video_media_id?: string | null;
}
import type { WeddingFilm } from "./films";
import type { PublicVendor } from "./vendors";
import type { GalleryItem } from "./gallery";
export interface WeddingContent {
  gallery?: GalleryItem[];
  films?: WeddingFilm[];
  vendors?: PublicVendor[];
  package_catalog?: PackageCatalog;
  settings: {
    instagram_username?: string | null;
    seo_site_name?: string | null;
    seo_title?: string | null;
    seo_description?: string | null;
    favicon_media_id?: string | null;
    show_vendor_section?: boolean;
    package_inquiry_template?: string | null;
    brand_name: string;
    hero_title: string;
    hero_subtitle: string;
    film_title?: string | null;
    contact_email: string;
    whatsapp_number: string | null;
    whatsapp_contacts?: WhatsAppContact[];
    copyright_start_year: number;
    hero_video_id?: string | null;
    hero_poster_id?: string | null;
    logo_media_id?: string | null;
  } | null;
  services: WeddingService[];
  team_members: PublicCrewMember[];
  testimonials: WeddingTestimonial[];
  social_links: { id: string; platform: string; label: string; url: string }[];
}
export async function weddingContent(): Promise<WeddingContent> {
  const empty: WeddingContent = {
    package_catalog: emptyCatalog,
    settings: null,
    services: [],
    team_members: [],
    testimonials: [],
    social_links: [],
  };
  if (!publicConfigured) return empty;
  try {
    const content = await publicRpc<WeddingContent>("public_content");
    const [vendors, films, gallery] = await Promise.all([
      content.settings?.show_vendor_section === true
        ? publicRpc<PublicVendor[]>("public_vendors").catch(() => [])
        : Promise.resolve([]),
      publicRpc<WeddingFilm[]>("public_films").catch(() => []),
      publicRpc<GalleryItem[]>("public_gallery").catch(() => []),
    ]);
    return {
      gallery,
      vendors,
      films,
      package_catalog: content.package_catalog || emptyCatalog,
      settings: content.settings || null,
      services: content.services || [],
      team_members: content.team_members || [],
      testimonials: content.testimonials || [],
      social_links: configuredSocialLinks(
        content.settings,
        content.social_links || [],
      ),
    };
  } catch {
    return empty;
  }
}
