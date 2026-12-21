import GalleryShowcase from "@/components/wedding/gallery/GalleryShowcase";
import FilmSlider from "@/components/wedding/film/FilmSlider";
import { filmSlides } from "@/lib/wedding/films";
import VendorShowcase from "@/components/wedding/vendors/VendorShowcase";
import PackageShowcase from "@/components/wedding/packages/PackageShowcase";
import { splitCrew } from "@/lib/wedding/crew";
import LuxeOwner from "./LuxeOwner";
import localFont from "next/font/local";
import { getTranslations } from "next-intl/server";
import type { WeddingPageContent } from "@/lib/wedding/page-content";
import { publishedSections } from "@/lib/wedding/sections";
import PublishedEmpty from "@/components/wedding/PublishedEmpty";
import LuxeHeader from "./LuxeHeader";
import LuxeHero from "./LuxeHero";
import LuxeServices from "./LuxeServices";
import LuxeCrew from "./LuxeCrew";
import LuxeGallery from "./LuxeGallery";
import LuxeContact from "./LuxeContact";
import LuxeMotion from "./LuxeMotion";
import styles from "./Luxe.module.css";

const display = localFont({
  src: [
    {
      path: "../../../public/fonts/cormorantgaramond/Regular.ttf",
      weight: "300 700",
      style: "normal",
    },
    {
      path: "../../../public/fonts/cormorantgaramond/Italic.ttf",
      weight: "300 700",
      style: "italic",
    },
  ],
  variable: "--font-luxe-display",
  display: "swap",
});
const sans = localFont({
  src: "../../../public/fonts/manrope/Regular.ttf",
  weight: "200 800",
  variable: "--font-luxe-sans",
  display: "swap",
});
export default async function StyleTwoWebsite({
  content,
}: {
  content: WeddingPageContent;
}) {
  const t = await getTranslations("wedding");
  const sections = publishedSections(content);
  const slides = filmSlides(content);
  const { owner, crew } = splitCrew(content.team_members);
  return (
    <div
      id="livina-luxe"
      lang="id"
      className={`${styles.site} ${display.variable} ${sans.variable}`}
    >
      {sections.ids[0] && (
        <a href={`#${sections.ids[0]}`} className={styles.skip}>
          {t("skip")}
        </a>
      )}
      {content.hero.brand_name && (
        <LuxeHeader
          brand={content.hero.brand_name}
          logo={content.settings?.logo_media_id}
          sections={sections.ids}
        />
      )}
      <main id="top">
        {sections.empty && <PublishedEmpty />}
        {sections.hero && (
          <LuxeHero
            title={content.hero.hero_title}
            subtitle={content.hero.hero_subtitle}
            poster={slides[0]?.poster || content.hero.hero_poster_url}
            nextSection={sections.ids[0]}
            hasVideo={!!slides.length}
            brand={content.hero.brand_name}
          />
        )}
        {content.services.length > 0 && (
          <LuxeServices
            services={content.services}
            catalog={content.package_catalog}
            settings={content.settings}
          />
        )}
        {!!slides.length && (
          <div id="films">
            <FilmSlider
              slides={slides}
              title={content.hero.film_title}
              tone="light"
              anchor="luxe-film"
            />
          </div>
        )}
        {content.package_catalog && (
          <PackageShowcase
            catalog={content.package_catalog}
            settings={content.settings}
            tone="light"
          />
        )}
        {owner && <LuxeOwner member={owner} />}
        {crew.length > 0 && <LuxeCrew members={crew} preview={false} />}
        {content.testimonials.length > 0 && (
          <LuxeGallery testimonials={content.testimonials} />
        )}
        {!!content.gallery?.length && (
          <GalleryShowcase items={content.gallery} tone="light" />
        )}
        {content.settings?.show_vendor_section === true &&
          !!content.vendors?.length && (
            <VendorShowcase vendors={content.vendors} tone="light" />
          )}
        {sections.footer && <LuxeContact content={content} />}
      </main>
      <LuxeMotion />
    </div>
  );
}
