"use client";

import { useTranslations } from "next-intl";
import { ChevronDownIcon } from "@/icons";
import styles from "./Wedding.module.css";

interface WeddingHeroProps {
  title: string;
  subtitle: string;
  video: string;
  poster: string;
  nextSection?: string;
}
export default function WeddingHero({
  title,
  subtitle,
  video,
  poster,
  nextSection,
}: WeddingHeroProps) {
  const t = useTranslations("wedding");
  return (
    <>
      {(title || subtitle) && (
        <section
          className={styles.hero}
          aria-labelledby={title ? "wedding-title" : undefined}
        >
          <div className={styles.heroCaption}>
            {title && (
              <h1
                id="wedding-title"
                className={styles.heroTitle}
                aria-label={title}
              >
                {title.split(" ").map((word, index) => (
                  <span
                    className={styles.heroWord}
                    key={`${word}-${index}`}
                    aria-hidden="true"
                  >
                    {word.split("").map((letter, n) => (
                      <span
                        key={n}
                        style={{
                          animationDelay: `${0.15 + index * 0.25 + n * 0.045}s`,
                        }}
                      >
                        {letter}
                      </span>
                    ))}
                  </span>
                ))}
              </h1>
            )}
            {subtitle && <p className={styles.heroTagline}>{subtitle}</p>}
          </div>
          {(video || poster || nextSection) && (
            <a
              href={video || poster ? "#livina-film" : `#${nextSection}`}
              className={styles.scrollHint}
              aria-label={t("scroll")}
            >
              <ChevronDownIcon className="size-7" />
            </a>
          )}
        </section>
      )}
    </>
  );
}
