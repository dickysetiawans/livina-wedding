"use client";
import { useState } from "react";
import { useTranslations } from "next-intl";
import type { PackageVariant } from "@/lib/wedding/packages";
import {
  packageMoney,
  visiblePackageVariants,
} from "@/lib/wedding/package-detail";
import styles from "./PackageDetailPage.module.css";
export default function PackageVenueOptions({
  variants,
  selectedId,
  onSelect,
}: {
  variants: PackageVariant[];
  selectedId?: string;
  onSelect: (variant: PackageVariant) => void;
}) {
  const t = useTranslations("weddingPackages");
  const [search, setSearch] = useState("");
  const [pax, setPax] = useState("");
  const [region, setRegion] = useState("");
  const visible = visiblePackageVariants(variants, search, pax, region);
  const regions = [
    ...new Set(
      variants
        .map((v) => v.region)
        .filter(
          (value): value is string =>
            Boolean(value) && value !== "Belum dicantumkan",
        ),
    ),
  ];
  return (
    <>
      <div className={styles.filters}>
        <label>
          <span>{t("searchOffers")}</span>
          <input
            type="search"
            value={search}
            placeholder={t("searchOffers")}
            onChange={(e) => setSearch(e.target.value)}
          />
        </label>
        <label>
          <span>{t("capacity")}</span>
          <select value={pax} onChange={(e) => setPax(e.target.value)}>
            <option value="">{t("allPax")}</option>
            {[...new Set(variants.map((v) => v.pax))]
              .sort((a, b) => a - b)
              .map((n) => (
                <option key={n} value={n}>
                  {n ? t("pax", { count: n }) : t("unknownPax")}
                </option>
              ))}
          </select>
        </label>
        {!!regions.length && (
          <label>
            <span>{t("region")}</span>
            <select value={region} onChange={(e) => setRegion(e.target.value)}>
              <option value="">{t("allRegions")}</option>
              {regions.map((r) => (
                <option key={r} value={r}>
                  {r}
                </option>
              ))}
            </select>
          </label>
        )}
      </div>
      <p className={styles.results} role="status" aria-live="polite">
        {t("resultsCount", { count: visible.length })}
      </p>
      <div className={styles.venueGrid}>
        {visible.map((v) => (
          <article
            key={v.id}
            className={styles.venueCard}
            data-selected={selectedId === v.id}
          >
            <p className={styles.eyebrow}>
              {v.pax ? t("pax", { count: v.pax }) : t("unknownPax")}
            </p>
            <h3>{v.venue_name || v.name}</h3>
            {v.region && v.region !== "Belum dicantumkan" && (
              <p className={styles.muted}>{v.region}</p>
            )}
            <p className={styles.venuePrice}>{packageMoney(v.price)}</p>
            {v.notes && (
              <details className={styles.offerNotes}>
                <summary>{t("variantNotes")}</summary>
                <p>{v.notes}</p>
              </details>
            )}
            <button
              className={styles.outlineButton}
              type="button"
              aria-pressed={selectedId === v.id}
              onClick={() => onSelect(v)}
            >
              {selectedId === v.id
                ? t("offerChosen")
                : t(v.venue_name ? "chooseVenue" : "chooseOffer")}
            </button>
          </article>
        ))}
      </div>
      {!visible.length && (
        <div className={styles.empty}>
          <p>{t("noOffers")}</p>
          <button
            className={styles.outlineButton}
            type="button"
            onClick={() => {
              setSearch("");
              setPax("");
              setRegion("");
            }}
          >
            {t("clearFilters")}
          </button>
        </div>
      )}
    </>
  );
}
