"use client";

import { useState } from "react";
import PackageDetails from "./PackageDetails";
import type { PackageVariant } from "@/lib/wedding/packages";
import Image from "next/image";
import { useTranslations } from "next-intl";
import { shortPrice } from "@/lib/wedding/package-inquiry";
import type { WeddingContent } from "@/lib/wedding/content";
import type {
  PackageCatalog,
  PackageImage,
  WeddingPackage,
} from "@/lib/wedding/packages";
import PackageInquiry from "./PackageInquiry";
import styles from "./PackageShowcase.module.css";

function PhotoGrid({ photos }: { photos: PackageImage[] }) {
  return (
    <div className={styles.offerPhotos}>
      {photos.map((photo) => (
        <figure key={photo.id}>
          <div className={styles.offerPhoto}>
            <Image
              src={`/api/wedding/media/${photo.photo_media_id}`}
              alt={photo.caption || photo.name}
              fill
              unoptimized
              sizes="(max-width:600px) 25vw, 120px"
              className={styles.cover}
            />
          </div>
          <figcaption>{photo.name}</figcaption>
        </figure>
      ))}
    </div>
  );
}

export default function PackageOffer({
  item,
  catalog,
  settings,
}: {
  item: WeddingPackage;
  catalog: PackageCatalog;
  settings: WeddingContent["settings"];
}) {
  const t = useTranslations("weddingPackages");
  const [selected, setSelected] = useState<PackageVariant | null>(null);
  const photos = item.photos ?? [];
  const choice = selected
    ? {
        ...item,
        name: `${item.name} / ${selected.venue_name || selected.name}${selected.pax ? ` / ${selected.pax} pax` : ""}`,
        price: selected.price,
        price_from: false,
        benefits: [
          ...item.benefits,
          ...(selected.notes ? [selected.notes] : []),
        ],
      }
    : item;
  const price = shortPrice(item.price);
  return (
    <article
      className={`${styles.card} ${item.background_media_id ? styles.withBackground : ""}`}
    >
      {item.background_media_id && (
        <Image
          src={`/api/wedding/media/${item.background_media_id}`}
          alt=""
          fill
          unoptimized
          sizes="(max-width:767px) 90vw, 35vw"
          className={styles.offerBackground}
        />
      )}
      <p className={styles.type}>
        {t(item.package_kind === "all_in" ? "allIn" : "nonVenue")}
      </p>
      <h3>{item.name}</h3>
      <p className={styles.price}>
        {item.price_from ? t("fromPrice", { price }) : price}
      </p>
      <p className={styles.benefitTitle}>{t("benefits")}</p>
      <ul>
        {item.benefits.map((benefit, index) => (
          <li key={index}>{benefit}</li>
        ))}
      </ul>
      {photos.length > 0 && <PhotoGrid photos={photos.slice(0, 3)} />}
      {photos.length > 3 && (
        <details className={styles.extraPhotos}>
          <summary>{t("morePhotos")}</summary>
          <PhotoGrid photos={photos.slice(3)} />
        </details>
      )}
      <PackageDetails
        item={item}
        selectedId={selected?.id}
        onSelect={setSelected}
      />
      {selected && (
        <p>
          {t("selectedOffer")} - {choice.name} - {shortPrice(choice.price)}
        </p>
      )}
      <PackageInquiry item={choice} catalog={catalog} settings={settings} />
    </article>
  );
}
