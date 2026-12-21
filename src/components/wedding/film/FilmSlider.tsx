"use client";
import { useEffect, useId, useRef, useState } from "react";
import Image from "next/image";
import { useTranslations } from "next-intl";
import { ChevronLeftIcon, PlayFilmIcon } from "@/icons";
import CrewDialog from "@/components/crew/CrewDialog";
import { filmIndex, type FilmSlide } from "@/lib/wedding/films";
import styles from "./FilmSlider.module.css";

export function FilmPlayer({
  slide,
  label,
}: {
  slide: FilmSlide;
  label: string;
}) {
  const t = useTranslations("weddingFilm");
  const player = useRef<HTMLVideoElement>(null);
  const [failed, setFailed] = useState(false);
  useEffect(() => {
    const video = player.current;
    if (video) {
      video.src = slide.video;
      void video.play().catch(() => {});
    }
    return () => {
      if (video) {
        video.pause();
        video.removeAttribute("src");
        video.load();
      }
    };
  }, [slide.video]);
  return (
    <>
      <video
        ref={player}
        src={slide.video}
        poster={slide.poster || undefined}
        controls
        autoPlay
        playsInline
        preload="metadata"
        aria-label={label}
        onError={() => setFailed(true)}
        className={styles.player}
      />
      {failed && (
        <p role="alert" className={styles.error}>
          {t("unavailable")}
        </p>
      )}
    </>
  );
}

export default function FilmSlider({
  slides,
  title,
  tone,
  anchor = "livina-film",
}: {
  slides: FilmSlide[];
  title?: string;
  tone: "dark" | "light";
  anchor?: string;
}) {
  const t = useTranslations("weddingFilm");
  const [index, setIndex] = useState(0);
  const [playing, setPlaying] = useState(false);
  const touch = useRef<{ x: number; y: number } | null>(null);
  const swiped = useRef(false);
  const frameId = useId();
  const active = filmIndex(index, slides.length);
  const slide = slides[active];
  const heading = title?.trim() || t("title");
  function move(delta: number) {
    setIndex(filmIndex(active + delta, slides.length));
  }
  if (!slide) return null;
  return (
    <section
      id={anchor}
      className={styles.section}
      data-tone={tone}
      aria-labelledby={`${frameId}-title`}
    >
      <div
        id={frameId}
        className={styles.frame}
        role="region"
        aria-roledescription="carousel"
        aria-label={heading}
        onKeyDown={(event) => {
          if (event.key === "ArrowLeft" || event.key === "ArrowRight") {
            event.preventDefault();
            const rtl =
              window.getComputedStyle(event.currentTarget).direction === "rtl";
            move((event.key === "ArrowLeft" ? -1 : 1) * (rtl ? -1 : 1));
          }
        }}
      >
        <button
          type="button"
          className={styles.thumbnail}
          aria-label={t("play", { current: active + 1, total: slides.length })}
          onPointerDown={(event) => {
            touch.current = { x: event.clientX, y: event.clientY };
            swiped.current = false;
          }}
          onPointerCancel={() => {
            touch.current = null;
          }}
          onPointerUp={(event) => {
            const start = touch.current;
            touch.current = null;
            if (!start || slides.length < 2) return;
            const dx = event.clientX - start.x,
              dy = event.clientY - start.y;
            if (Math.abs(dx) > 50 && Math.abs(dx) > Math.abs(dy)) {
              swiped.current = true;
              const rtl =
                window.getComputedStyle(event.currentTarget).direction ===
                "rtl";
              move((dx < 0 ? 1 : -1) * (rtl ? -1 : 1));
            }
          }}
          onClick={() => {
            if (swiped.current) {
              swiped.current = false;
              return;
            }
            setPlaying(true);
          }}
        >
          {slide.poster && (
            <Image
              key={slide.id}
              src={slide.poster}
              alt=""
              fill
              unoptimized
              draggable={false}
              sizes="98vw"
              className={styles.poster}
            />
          )}
          <span className={styles.shade} aria-hidden="true" />
          <span className={styles.play} aria-hidden="true">
            <span className={styles.playCircle}>
              <PlayFilmIcon />
            </span>
          </span>
        </button>
        {slides.length > 1 && (
          <>
            <button
              type="button"
              className={`${styles.arrow} ${styles.previous}`}
              aria-label={t("previous")}
              aria-controls={frameId}
              onClick={() => move(-1)}
            >
              <ChevronLeftIcon className="rtl:rotate-180" />
            </button>
            <button
              type="button"
              className={`${styles.arrow} ${styles.next}`}
              aria-label={t("next")}
              aria-controls={frameId}
              onClick={() => move(1)}
            >
              <ChevronLeftIcon className="rotate-180 rtl:rotate-0" />
            </button>
            <div
              className={styles.indicators}
              role="group"
              aria-label={t("navigation")}
            >
              {slides.map((s, i) => (
                <button
                  type="button"
                  key={s.id}
                  aria-label={t("choose", { number: i + 1 })}
                  aria-current={i === active ? "true" : undefined}
                  aria-controls={frameId}
                  onClick={() => setIndex(i)}
                >
                  <span />
                </button>
              ))}
            </div>
          </>
        )}
        <h2 id={`${frameId}-title`} className={styles.heading}>
          {heading}
        </h2>
      </div>
      <p className="sr-only" role="status" aria-live="polite">
        {t("position", { current: active + 1, total: slides.length })}
      </p>
      {playing && (
        <CrewDialog
          title={heading}
          onClose={() => setPlaying(false)}
          size="form"
        >
          <FilmPlayer key={slide.id} slide={slide} label={heading} />
        </CrewDialog>
      )}
    </section>
  );
}
