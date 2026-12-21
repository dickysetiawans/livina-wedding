"use client";
import PackageOffer from "./PackageOffer";
import type { WeddingContent } from "@/lib/wedding/content";
import { useState } from "react";
import Image from "next/image";
import { useTranslations } from "next-intl";
import {
  packageBrowseSelection,
  type PackageCatalog,
} from "@/lib/wedding/packages";
import styles from "./PackageShowcase.module.css";
interface Props {
  catalog: PackageCatalog;
  tone: "dark" | "light";
  settings?: WeddingContent["settings"];
}
export default function PackageShowcase({
  catalog,
  tone,
  settings = null,
}: Props) {
  const t = useTranslations("weddingPackages");
  const [state, setState] = useState<{
    category: string | null;
    subcategory: string | null;
    kind: string;
    limit: number;
  }>({ category: null, subcategory: null, kind: "all", limit: 4 });
  const selected = packageBrowseSelection(
    catalog,
    state.category,
    state.subcategory,
    state.kind,
  );
  if (!selected.category) return null;
  const limit =
    state.category === selected.category.id &&
    state.subcategory === (selected.subcategory?.id ?? null) &&
    state.kind === selected.kind
      ? state.limit
      : 4;
  const key = `${selected.category.id}:${selected.subcategory?.id || ""}:${selected.kind}`;
  const visible = selected.packages.slice(0, limit);
  const label =
    selected.category.name +
    (selected.subcategory ? ` / ${selected.subcategory.name}` : "");
  const kindLabel = (kind: string) =>
    t(
      kind === "all"
        ? "allCoverage"
        : kind === "all_in"
          ? "coverageAllIn"
          : kind === "wo_only"
            ? "coverageWo"
            : kind === "without_catering"
              ? "coverageWithoutCatering"
              : "coverageNonVenue",
    );
  const pdfUrl = "/api/wedding/packages/pdf";
  return (
    <section
      id="packages"
      data-tone={tone}
      className={styles.section}
      aria-labelledby="packages-title"
    >
      <header className={styles.heading}>
        <p>{t("eyebrow")}</p>
        <h2 id="packages-title">{t("title")}</h2>
        <p>{t("intro")}</p>
      </header>
      <div className={styles.browseControls}>
        <div
          role="group"
          aria-label={t("categories")}
          className={styles.categoryTabs}
        >
          {selected.categories.map((category) => (
            <button
              type="button"
              key={category.id}
              aria-pressed={category.id === selected.category?.id}
              aria-controls="package-results"
              onClick={() =>
                setState({
                  category: category.id,
                  subcategory: null,
                  kind: "all",
                  limit: 4,
                })
              }
            >
              {category.name}
            </button>
          ))}
        </div>
        {(selected.subcategories.length > 1 || selected.kinds.length > 1) && (
          <div className={styles.filterPanel}>
            {selected.subcategories.length > 1 && (
              <label>
                <span>{t("subcultureLabel")}</span>
                <select
                  value={selected.subcategory?.id ?? ""}
                  onChange={(event) =>
                    setState({
                      category: selected.category!.id,
                      subcategory: event.target.value,
                      kind: "all",
                      limit: 4,
                    })
                  }
                >
                  {selected.subcategories.map((c) => (
                    <option key={c.id} value={c.id}>
                      {c.name}
                    </option>
                  ))}
                </select>
              </label>
            )}
            {selected.kinds.length > 1 && (
              <label>
                <span>{t("coverageLabel")}</span>
                <select
                  value={selected.kind}
                  onChange={(event) =>
                    setState({
                      category: selected.category!.id,
                      subcategory: selected.subcategory?.id ?? null,
                      kind: event.target.value,
                      limit: 4,
                    })
                  }
                >
                  {["all", ...selected.kinds].map((k) => (
                    <option key={k} value={k}>
                      {kindLabel(k)}
                    </option>
                  ))}
                </select>
              </label>
            )}
          </div>
        )}
        <div className={styles.resultsToolbar}>
          <p>
            {t("browseSummary", {
              category: label,
              kind:
                selected.kinds.length === 1
                  ? kindLabel(selected.kinds[0])
                  : kindLabel(selected.kind),
            })}
          </p>
          {catalog.packages.length > 0 && (
            <a className={styles.download} href={pdfUrl} download>
              {t("generatePdf")}
            </a>
          )}
        </div>
      </div>
      <p className="sr-only" role="status" aria-live="polite">
        {t("results", {
          category: label,
          kind: kindLabel(selected.kind),
          count: visible.length,
          total: selected.packages.length,
        })}
      </p>
      <div id="package-results" className={styles.prices} key={key}>
        {visible.map((item) => (
          <PackageOffer
            key={item.id}
            tone={tone}
            item={item}
            catalog={catalog}
            settings={settings}
          />
        ))}
      </div>
      {selected.packages.length > limit && (
        <div className={styles.more}>
          <button
            type="button"
            aria-controls="package-results"
            onClick={() =>
              setState({
                category: selected.category!.id,
                subcategory: selected.subcategory?.id ?? null,
                kind: selected.kind,
                limit: limit + 4,
              })
            }
          >
            {t("showMore")}
          </button>
        </div>
      )}
      {selected.gallery.length > 0 && (
        <div id="package-gallery" className={styles.gallerySection}>
          <h3>{label}</h3>
          <div
            className={styles.gallery}
            key={selected.category.id + ":" + (selected.subcategory?.id ?? "")}
          >
            {selected.gallery.map((photo) => (
              <figure key={photo.id}>
                <button
                  type="button"
                  className={styles.photo}
                  aria-label={photo.name}
                >
                  <Image
                    src={`/api/wedding/media/${photo.photo_media_id}`}
                    alt={photo.caption || photo.name}
                    fill
                    unoptimized
                    sizes="(max-width:600px) 90vw, (max-width:1000px) 45vw, 22vw"
                    className={styles.cover}
                  />
                </button>
                <figcaption>
                  <strong>{photo.name}</strong>
                  {photo.caption && <p>{photo.caption}</p>}
                </figcaption>
              </figure>
            ))}
          </div>
        </div>
      )}
    </section>
  );
}
