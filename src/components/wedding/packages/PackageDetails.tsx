"use client";
import {packageCoverageKey} from "@/lib/wedding/packages";

import { useState } from "react";
import Image from "next/image";
import { useTranslations } from "next-intl";
import { Link } from "@/i18n/navigation";
import type { WeddingContent } from "@/lib/wedding/content";
import type {
  PackageCatalog,
  WeddingPackage,
  PackageVariant,
} from "@/lib/wedding/packages";
import {
  isPackageTerm,
  additionalPackageBenefits,
  packageMoney,
  selectedPackageOffer,
} from "@/lib/wedding/package-detail";
import PackageBenefitGroups from "./PackageBenefitGroups";
import PackageVenueOptions from "./PackageVenueOptions";
import PackageCateringNotice from "./PackageCateringNotice";
import PackageInquiry from "./PackageInquiry";
import styles from "./PackageDetailPage.module.css";
interface Props {
  item: WeddingPackage;
  catalog: PackageCatalog;
  settings: WeddingContent["settings"];
  tone: "dark" | "light";
  backHref: string;
}
export default function PackageDetails({
  item,
  catalog,
  settings,
  tone,
  backHref,
}: Props) {
  const t = useTranslations("weddingPackages");
  const [selected, setSelected] = useState<PackageVariant | null>(null);
  const [mobileExpanded, setMobileExpanded] = useState(false);
  const variants = item.variants ?? [];
  const sections = item.sections ?? [];
  const terms = sections.filter(isPackageTerm);
  const additionalBenefits = additionalPackageBenefits(item);
  const simple = !variants.length;
  const showNav = !!(variants.length || item.vendors?.length || terms.length);
  const choice = selectedPackageOffer(item, selected);
  const group = catalog.categories.find((c) => c.id === item.category_id)?.name;
  const photos = item.photos ?? [];
  const scrollToOffers = () =>
    document.getElementById("package-prices")?.scrollIntoView({
      behavior: window.matchMedia("(prefers-reduced-motion: reduce)").matches
        ? "instant"
        : "smooth",
      block: "start",
    });
  function choose(variant: PackageVariant) {
    setSelected(variant);
    setMobileExpanded(true);
  }
  return (
    <main className={styles.page} data-tone={tone} data-simple={simple}>
      <header className={styles.topbar}>
        <Link href={backHref} className={styles.back}>
          {t("backToPackages")}
        </Link>
        <span>{settings?.brand_name || "Livina Wedding"}</span>
      </header>
      <div className={styles.container}>
        <section
          className={styles.hero}
          data-summary={simple && !item.background_media_id}
        >
          <div>
            <p className={styles.eyebrow}>{t("detailEyebrow")}</p>
            <p className={styles.tags}>
              {group} /{" "}
              {t(packageCoverageKey(item))}
            </p>
            <h1>{item.name}</h1>
            <PackageCateringNotice
              item={item}
              className={styles.cateringNotice}
            />
            <p className={styles.heroIntro}>{t("detailIntro")}</p>
            {(!simple || item.background_media_id) && (
              <p className={styles.startPrice}>
                {item.price_from && <span>{t("startingPrice")}</span>}
                <strong>{packageMoney(item.price)}</strong>
              </p>
            )}
            {simple && item.background_media_id && (
              <PackageInquiry
                item={choice}
                catalog={catalog}
                settings={settings}
                className={styles.primaryButton}
                label={t("askShort")}
              />
            )}
          </div>
          {simple && !item.background_media_id && (
            <div className={styles.heroSummary}>
              <p className={styles.eyebrow}>{t("heroOffer")}</p>
              <h2>{item.name}</h2>
              <strong>{packageMoney(item.price)}</strong>
              <p className={styles.muted}>{t("fixedPrice")}</p>
              <PackageInquiry
                item={choice}
                catalog={catalog}
                settings={settings}
                className={styles.primaryButton}
                label={t("askShort")}
              />
              <p className={styles.selectionHint}>{t("selectionNotice")}</p>
            </div>
          )}
          {item.background_media_id && (
            <div className={styles.heroPhoto}>
              <Image
                src={`/api/wedding/media/${item.background_media_id}`}
                alt={item.name}
                fill
                unoptimized
                sizes="(max-width:900px) 90vw, 40vw"
              />
            </div>
          )}
        </section>
        {showNav && (
          <nav className={styles.sectionNav} aria-label={t("details")}>
            {!!variants.length && (
              <a href="#package-prices">{t("priceOptions")}</a>
            )}
            <a href="#package-benefits">{t("benefitGroups")}</a>
            {!!item.vendors?.length && (
              <a href="#package-vendors">{t("vendors")}</a>
            )}
            {!!terms.length && <a href="#package-terms">{t("terms")}</a>}
          </nav>
        )}
        <div className={styles.layout}>
          <div className={styles.content}>
            {!!variants.length && (
              <section id="package-prices" className={styles.section}>
                <div className={styles.sectionHeading}>
                  <h2>{t("priceOptions")}</h2>
                </div>
                <PackageVenueOptions
                  variants={variants}
                  selectedId={selected?.id}
                  onSelect={choose}
                />
              </section>
            )}
            <section id="package-benefits" className={styles.section}>
              <div className={styles.sectionHeading}>
                <h2>{t("benefitGroups")}</h2>
              </div>
              <p className={styles.sectionIntro}>{t("benefitIntro")}</p>
              {sections.some((s) => !isPackageTerm(s)) ? (
                <>
                  <PackageBenefitGroups sections={sections} />
                  {additionalBenefits.length > 0 && (
                    <section className={styles.benefitPanel}>
                      <h3>{t("additionalBenefits")}</h3>
                      <ul>
                        {additionalBenefits.map((line, i) => (
                          <li key={i}>{line}</li>
                        ))}
                      </ul>
                    </section>
                  )}
                </>
              ) : (
                <div className={styles.benefitPanel}>
                  <ul>
                    {item.benefits.map((line, i) => (
                      <li key={i}>{line}</li>
                    ))}
                  </ul>
                </div>
              )}
            </section>
            {!!photos.length && (
              <section className={styles.section}>
                <h2>{t("detailPhotos")}</h2>
                <div className={styles.photoGrid}>
                  {photos.map((photo) => (
                    <figure key={photo.id}>
                      <div>
                        <Image
                          src={`/api/wedding/media/${photo.photo_media_id}`}
                          alt={photo.caption || photo.name}
                          fill
                          unoptimized
                          sizes="(max-width:600px) 90vw, 30vw"
                        />
                      </div>
                      <figcaption>
                        <strong>{photo.name}</strong>
                        {photo.caption && <p>{photo.caption}</p>}
                      </figcaption>
                    </figure>
                  ))}
                </div>
              </section>
            )}
            {!!item.vendors?.length && (
              <section id="package-vendors" className={styles.section}>
                <div className={styles.sectionHeading}>
                  <h2>{t("vendors")}</h2>
                </div>
                {[...new Set(item.vendors.map((v) => v.category))].map(
                  (category) => (
                    <section key={category} className={styles.vendorCategory}>
                      <h3>{category}</h3>
                      <div className={styles.vendorGrid}>
                        {item
                          .vendors!.filter((v) => v.category === category)
                          .map((v) => (
                            <article className={styles.vendorCard} key={v.id}>
                              {v.photo_media_id && (
                                <Image
                                  src={`/api/wedding/media/${v.photo_media_id}`}
                                  alt={v.name}
                                  width={88}
                                  height={88}
                                  unoptimized
                                />
                              )}
                              <div>
                                <p className={styles.badge}>
                                  {v.is_included ? t("included") : t("upgrade")}
                                </p>
                                <h4>{v.name}</h4>
                                {!v.is_included && (
                                  <strong>{packageMoney(v.price)}</strong>
                                )}
                                {v.instagram && <p>{v.instagram}</p>}
                                {v.description && <p>{v.description}</p>}
                                {v.notes && v.notes !== v.description && (
                                  <p>{v.notes}</p>
                                )}
                              </div>
                            </article>
                          ))}
                      </div>
                    </section>
                  ),
                )}
              </section>
            )}
            {!!terms.length && (
              <section id="package-terms" className={styles.section}>
                <div className={styles.sectionHeading}>
                  <h2>{t("terms")}</h2>
                </div>
                <div className={styles.terms}>
                  {terms.map((term) => (
                    <details key={term.id}>
                      <summary>{term.name}</summary>
                      <ul>
                        {term.benefits.map((line, i) => (
                          <li key={i}>{line}</li>
                        ))}
                      </ul>
                    </details>
                  ))}
                </div>
              </section>
            )}
          </div>
          <aside
            id="package-selection"
            className={styles.selection}
            aria-label={t("selectionTitle")}
          >
            <button
              type="button"
              className={styles.mobileToggle}
              aria-expanded={mobileExpanded}
              aria-controls="package-choice-body"
              onClick={() => setMobileExpanded((v) => !v)}
            >
              <span>{t("selectionTitle")}</span>
              <strong>
                {selected || !variants.length
                  ? packageMoney(choice.price)
                  : t("viewSelection")}
              </strong>
            </button>
            <div
              id="package-choice-body"
              className={styles.selectionBody}
              data-expanded={mobileExpanded}
            >
              <p className={styles.eyebrow}>{t("selectionTitle")}</p>
              <h2>{item.name}</h2>
              {selected ? (
                <>
                  <h3>{selected.venue_name || selected.name}</h3>
                  <dl>
                    <div>
                      <dt>{t("capacity")}</dt>
                      <dd>
                        {selected.pax
                          ? t("pax", { count: selected.pax })
                          : t("unknownPax")}
                      </dd>
                    </div>
                    <div>
                      <dt>{t("packagePrice")}</dt>
                      <dd>{packageMoney(selected.price)}</dd>
                    </div>
                  </dl>
                </>
              ) : variants.length ? (
                <p className={styles.muted}>{t("noSelection")}</p>
              ) : (
                <strong className={styles.summaryPrice}>
                  {packageMoney(item.price)}
                </strong>
              )}
              {selected || !variants.length ? (
                <PackageInquiry
                  item={choice}
                  catalog={catalog}
                  settings={settings}
                  className={styles.primaryButton}
                  label={t("validity")}
                />
              ) : (
                <button
                  className={styles.primaryButton}
                  type="button"
                  onClick={scrollToOffers}
                >
                  {t("chooseFirst")}
                </button>
              )}
              {selected && (
                <button
                  type="button"
                  className={styles.changeButton}
                  onClick={scrollToOffers}
                >
                  {t("changeSelection")}
                </button>
              )}
              <p className={styles.selectionHint}>{t("selectionNotice")}</p>
            </div>
          </aside>
        </div>
        <footer className={styles.footer}>
          <Link href={backHref}>{t("backToPackages")}</Link>
          <a href="/api/wedding/packages/pdf" download>
            {t("generatePdf")}
          </a>
        </footer>
      </div>
    </main>
  );
}
