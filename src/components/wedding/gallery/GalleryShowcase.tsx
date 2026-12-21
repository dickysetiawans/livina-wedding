"use client";
import { useState } from "react";
import Image from "next/image";
import { useTranslations } from "next-intl";
import { PlayFilmIcon } from "@/icons";
import CrewDialog from "@/components/crew/CrewDialog";
import { FilmPlayer } from "@/components/wedding/film/FilmSlider";
import type { GalleryItem } from "@/lib/wedding/gallery";
import styles from "./GalleryShowcase.module.css";
export default function GalleryShowcase({
  items,
  tone,
}: {
  items: GalleryItem[];
  tone: "dark" | "light";
}) {
  const t = useTranslations("weddingGallery");
  const [kind, setKind] = useState<"image" | "video">("image");
  const [limits, setLimits] = useState({ image: 5, video: 5 });
  const [selected, setSelected] = useState<GalleryItem | null>(null);
  const filtered = items.filter((item) => item.kind === kind);
  const media = (id: string) => `/api/wedding/media/${id}`;
  if (!items.length) return null;
  return (
    <section
      id="gallery"
      data-tone={tone}
      className={styles.section}
      aria-labelledby="gallery-heading"
    >
      <h2 id="gallery-heading">{t("title")}</h2>
      <div className={styles.tabs} role="group" aria-label={t("types")}>
        {(["image", "video"] as const).map((type) => (
          <button
            key={type}
            type="button"
            aria-pressed={kind === type}
            onClick={() => setKind(type)}
          >
            {t(type)}{" "}
            <span>({items.filter((x) => x.kind === type).length})</span>
          </button>
        ))}
      </div>
      <div key={kind} className={styles.grid}>
        {filtered.slice(0, limits[kind]).map((item) => (
          <button
            type="button"
            key={item.id}
            className={styles.card}
            aria-label={t(item.kind === "image" ? "openPhoto" : "openVideo")}
            onClick={() => setSelected(item)}
          >
            {(item.poster_media_id || item.kind === "image") && (
              <Image
                src={media(item.poster_media_id || item.media_id)}
                alt={item.kind === "image" ? item.alt_text || t("image") : ""}
                fill
                unoptimized
                sizes="(max-width:600px) 45vw, (max-width:1000px) 30vw, 18vw"
              />
            )}
            {item.kind === "video" && (
              <span className={styles.play} aria-hidden="true">
                <PlayFilmIcon />
              </span>
            )}
          </button>
        ))}
      </div>
      {!filtered.length && <p className={styles.empty}>{t("empty")}</p>}
      {filtered.length > limits[kind] && (
        <button
          type="button"
          className={styles.more}
          onClick={() =>
            setLimits((current) => ({ ...current, [kind]: current[kind] + 5 }))
          }
        >
          {t("more")}
        </button>
      )}
      {selected && (
        <CrewDialog
          title={t(selected.kind === "image" ? "image" : "video")}
          onClose={() => setSelected(null)}
          size="form"
        >
          {selected.kind === "image" ? (
            <Image
              src={media(selected.media_id)}
              width={1600}
              height={1200}
              unoptimized
              alt={selected.alt_text || t("image")}
              className={styles.full}
            />
          ) : (
            <FilmPlayer
              slide={{
                id: selected.id,
                video: media(selected.media_id),
                poster: selected.poster_media_id
                  ? media(selected.poster_media_id)
                  : "",
              }}
              label={t("video")}
            />
          )}
        </CrewDialog>
      )}
    </section>
  );
}
