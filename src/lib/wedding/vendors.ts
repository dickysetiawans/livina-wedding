export interface PublicVendor {
  id: string;
  name: string;
  category: string;
  instagram: string | null;
  description: string | null;
  is_default: boolean;
  upgrade_price: number;
  photo_media_id: string | null;
  photos: {
    id: string;
    name: string;
    photo_media_id: string;
    caption: string | null;
  }[];
  offers: {
    package_name: string;
    is_included: boolean;
    price: number;
    notes: string | null;
  }[];
}
export function vendorInstagram(value: string | null) {
  const handle = (value || "").trim().replace(/^@/, "");
  return /^[a-zA-Z0-9._]{1,30}$/.test(handle)
    ? `https://www.instagram.com/${handle}/`
    : null;
}
