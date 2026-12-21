export interface WeddingFilm {
  id: string;
  video_media_id: string;
  poster_media_id: string | null;
}
export interface FilmSlide {
  id: string;
  video: string;
  poster: string;
}
export function filmSlides(content: {
  films?: WeddingFilm[];
  settings: {
    hero_video_id?: string | null;
    hero_poster_id?: string | null;
  } | null;
}): FilmSlide[] {
  const media = (id: string) => `/api/wedding/media/${id}`;
  const films = (content.films ?? []).map((f) => ({
    id: f.id,
    video: media(f.video_media_id),
    poster: f.poster_media_id ? media(f.poster_media_id) : "",
  }));
  if (films.length) return films;
  return content.settings?.hero_video_id
    ? [
        {
          id: "legacy-film",
          video: media(content.settings.hero_video_id),
          poster: content.settings.hero_poster_id
            ? media(content.settings.hero_poster_id)
            : "",
        },
      ]
    : [];
}
export function filmIndex(index: number, count: number) {
  return count > 0 ? ((index % count) + count) % count : 0;
}
