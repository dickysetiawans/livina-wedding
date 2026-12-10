"use client";

import { Link, usePathname } from "@/i18n/navigation";
import Image from "next/image";
import { useTranslations } from "next-intl";
import { shortPrice } from "@/lib/wedding/package-inquiry";
import type { WeddingContent } from "@/lib/wedding/content";
import type {
  PackageCatalog,
  PackageImage,
  WeddingPackage,
} from "@/lib/wedding/packages";
import PackageCateringNotice from "./PackageCateringNotice";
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
  tone = "dark",
}: {
  item: WeddingPackage;
  catalog: PackageCatalog;
  settings: WeddingContent["settings"];
  tone?: "dark" | "light";
}) {
  const t = useTranslations("weddingPackages");
  const pathname = usePathname();
  const photos = item.photos ?? [];
  const source =
    pathname === "/style-1" || pathname === "/style-2"
      ? pathname.slice(1)
      : "home";
  const detailHref = {
    pathname: `/paket/${item.id}`,
    query: { style: tone === "light" ? "style-2" : "style-1", from: source },
  };
  const hasVariants = Boolean(item.variants?.length);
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
      <PackageCateringNotice item={item} className={styles.cateringNotice} />
      {hasVariants ? (
        <p className={styles.offerIntro}>{t("offerIntro")}</p>
      ) : (
        <>
          <p className={styles.benefitTitle}>{t("benefits")}</p>
          <ul>
            {item.benefits.map((benefit, index) => (
              <li key={index}>{benefit}</li>
            ))}
          </ul>
        </>
      )}
      {photos.length > 0 && <PhotoGrid photos={photos.slice(0, 3)} />}
      {photos.length > 3 && (
        <details className={styles.extraPhotos}>
          <summary>{t("morePhotos")}</summary>
          <PhotoGrid photos={photos.slice(3)} />
        </details>
      )}
      <Link href={detailHref} className={styles.cardAction}>
        {t("details")}
      </Link>
    </article>
  );
}
