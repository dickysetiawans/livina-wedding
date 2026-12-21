import GalleryShowcase from "@/components/wedding/gallery/GalleryShowcase";
import FilmSlider from "@/components/wedding/film/FilmSlider";
import { filmSlides } from "@/lib/wedding/films";
import VendorShowcase from "@/components/wedding/vendors/VendorShowcase";
import PackageShowcase from "@/components/wedding/packages/PackageShowcase";
import { splitCrew } from "@/lib/wedding/crew";
import WeddingOwner from "./WeddingOwner";
import { getTranslations } from "next-intl/server";
import localFont from "next/font/local";
import Image from "next/image";
import type { WeddingPageContent } from "@/lib/wedding/page-content";
import { publishedSections } from "@/lib/wedding/sections";
import WeddingHero from "./WeddingHero";
import WeddingServices from "./WeddingServices";
import WeddingCrew from "./WeddingCrew";
import WeddingGallery from "./WeddingGallery";
import WeddingContact from "./WeddingContact";
import WeddingMotion from "./WeddingMotion";
import PublishedEmpty from "./PublishedEmpty";
import styles from "./Wedding.module.css";

const sans = localFont({
  src: "../../../public/fonts/montserrat/Regular.ttf",
  weight: "100 900",
  display: "swap",
  variable: "--font-public",
});
const editorial = localFont({
  src: "../../../public/fonts/playfairdisplay/Regular.ttf",
  weight: "400 900",
  display: "swap",
  variable: "--font-wedding-serif",
});
export default async function StyleOneWebsite({
  content,
}: {
  content: WeddingPageContent;
}) {
  const t = await getTranslations("wedding");
  const sections = publishedSections(content);
  const slides = filmSlides(content);
  const { owner, crew } = splitCrew(content.team_members);
  const brand = content.hero.brand_name;
  return (
    <div
      id="livina-website"
      lang="id"
      className={`${styles.landing} ${sans.variable} ${editorial.variable}`}
    >
      {sections.ids[0] && (
        <a className={styles.skipLink} href={`#${sections.ids[0]}`}>
          {t("skip")}
        </a>
      )}
      {brand && (
        <header className={styles.header}>
          <a href="#top" aria-label={brand} className={styles.wordmark}>
            {content.settings?.logo_media_id ? (
              <Image
                src={`/api/wedding/media/${content.settings.logo_media_id}`}
                alt=""
                width={48}
                height={48}
                unoptimized
                className="object-contain"
              />
            ) : (
              <span className={styles.monogram}>
                L<span>W</span>
              </span>
            )}
            <span>{brand}</span>
          </a>
        </header>
      )}
      <main id="top">
        {sections.empty && <PublishedEmpty />}
        {sections.hero && (
          <WeddingHero
            title={content.hero.hero_title}
            subtitle={content.hero.hero_subtitle}
            video={slides[0]?.video || ""}
            poster={slides[0]?.poster || ""}
            nextSection={sections.ids[0]}
          />
        )}
        {!!slides.length && (
          <div id="films">
            <FilmSlider
              slides={slides}
              title={content.hero.film_title}
              tone="dark"
            />
          </div>
        )}
        {content.services.length > 0 && (
          <WeddingServices
            services={content.services}
            catalog={content.package_catalog}
            settings={content.settings}
          />
        )}
        {content.package_catalog && (
          <PackageShowcase
            catalog={content.package_catalog}
            settings={content.settings}
            tone="dark"
          />
        )}
        {owner && <WeddingOwner member={owner} />}
        {crew.length > 0 && <WeddingCrew members={crew} />}
        {content.testimonials.length > 0 && (
          <WeddingGallery testimonials={content.testimonials} />
        )}
        {!!content.gallery?.length && (
          <GalleryShowcase items={content.gallery} tone="dark" />
        )}
        {content.settings?.show_vendor_section === true &&
          !!content.vendors?.length && (
            <VendorShowcase vendors={content.vendors} tone="dark" />
          )}
        {sections.footer && <WeddingContact content={content} />}
      </main>
      <WeddingMotion />
    </div>
  );
}
