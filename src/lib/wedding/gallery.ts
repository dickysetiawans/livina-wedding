export interface GalleryItem {
  id: string;
  kind: "image" | "video";
  media_id: string;
  poster_media_id: string | null;
  alt_text: string | null;
}
