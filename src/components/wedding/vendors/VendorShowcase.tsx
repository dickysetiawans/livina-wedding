"use client";
import { useState } from "react";
import Image from "next/image";
import { useTranslations } from "next-intl";
import CrewDialog from "@/components/crew/CrewDialog";
import { vendorInstagram, type PublicVendor } from "@/lib/wedding/vendors";
import { packageMoney } from "@/lib/wedding/package-detail";

export default function VendorShowcase({
  vendors,
  tone,
}: {
  vendors: PublicVendor[];
  tone: "dark" | "light";
}) {
  const t = useTranslations("weddingVendors");
  const [category, setCategory] = useState("");
  const [selected, setSelected] = useState<PublicVendor | null>(null);
  const label = (v: PublicVendor) =>
    v.is_default
      ? t("default")
      : v.upgrade_price > 0
        ? t("upgrade", { price: packageMoney(v.upgrade_price) })
        : t("quote");
  return (
    <section id="vendors" className={tone === "dark" ? "dark" : ""}>
      <div className="bg-gray-25 px-6 py-16 text-gray-900 dark:bg-gray-950 dark:text-white">
        <div className="mx-auto max-w-7xl">
          <h2 className="text-center text-3xl font-semibold">{t("title")}</h2>
          <p className="mt-3 text-center text-gray-600 dark:text-gray-300">
            {t("subtitle")}
          </p>
          <div
            className="my-8 flex flex-wrap justify-center gap-2"
            role="group"
            aria-label={t("title")}
          >
            {["", ...new Set(vendors.map((v) => v.category))].map((c) => (
              <button
                type="button"
                key={c}
                aria-pressed={category === c}
                onClick={() => setCategory(c)}
                className={
                  category === c
                    ? "rounded-full bg-brand-600 px-5 py-2 text-white dark:bg-brand-500"
                    : "rounded-full border border-gray-300 bg-white px-5 py-2 text-gray-700 dark:border-gray-700 dark:bg-gray-900 dark:text-gray-200"
                }
              >
                {c || t("all")}
              </button>
            ))}
          </div>
          <div className="grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
            {vendors
              .filter((v) => !category || v.category === category)
              .map((v) => (
                <article
                  key={v.id}
                  className="flex flex-col overflow-hidden rounded-2xl border border-gray-200 bg-white shadow-theme-sm transition-transform hover:-translate-y-1 dark:border-gray-800 dark:bg-gray-900"
                >
                  {(v.photo_media_id || v.photos[0]?.photo_media_id) && (
                    <div className="relative aspect-video">
                      <Image
                        src={`/api/wedding/media/${v.photo_media_id || v.photos[0]?.photo_media_id}`}
                        alt={v.name}
                        fill
                        unoptimized
                        sizes="(max-width: 640px) 100vw, 33vw"
                        className="object-cover"
                      />
                    </div>
                  )}
                  <div className="flex flex-1 flex-col gap-3 p-6">
                    <p className="text-sm text-gray-500 dark:text-gray-400">
                      {v.category}
                    </p>
                    <h3 className="text-xl font-semibold">{v.name}</h3>
                    <p className="text-sm font-medium text-brand-600 dark:text-brand-300">
                      {label(v)}
                    </p>
                    {v.description && (
                      <p className="text-sm whitespace-pre-line text-gray-600 dark:text-gray-300">
                        {v.description}
                      </p>
                    )}
                    <button
                      type="button"
                      onClick={() => setSelected(v)}
                      className="mt-auto rounded-full bg-brand-600 px-5 py-3 text-white dark:bg-brand-500"
                    >
                      {t("view")}
                    </button>
                  </div>
                </article>
              ))}
          </div>
          <p className="mt-6 text-center text-sm text-gray-500 dark:text-gray-400">
            {t("reference")}
          </p>
        </div>
      </div>
      {selected && (
        <CrewDialog title={selected.name} onClose={() => setSelected(null)}>
          <p className="mb-3 text-brand-600 dark:text-brand-300">
            {label(selected)}
          </p>
          {selected.description && (
            <p className="mb-4 whitespace-pre-line text-gray-700 dark:text-gray-200">
              {selected.description}
            </p>
          )}
          {vendorInstagram(selected.instagram) && (
            <a
              href={vendorInstagram(selected.instagram)!}
              target="_blank"
              rel="noopener noreferrer"
              className="text-brand-600 underline dark:text-brand-300"
            >
              {selected.instagram} · {t("instagram")}
            </a>
          )}
          {!!selected.offers.length && (
            <div className="my-6 space-y-3">
              <h3 className="font-semibold text-gray-900 dark:text-white">
                {t("offers")}
              </h3>
              {selected.offers.map((o, i) => (
                <div
                  key={i}
                  className="rounded-xl border border-gray-200 p-4 text-sm text-gray-800 dark:border-gray-700 dark:text-gray-200"
                >
                  <strong>{o.package_name}</strong>
                  <p>
                    {o.is_included
                      ? t("included")
                      : t("upgrade", { price: packageMoney(o.price) })}
                  </p>
                  {o.notes && <p>{o.notes}</p>}
                </div>
              ))}
            </div>
          )}
          <h3 className="my-5 font-semibold text-gray-900 dark:text-white">
            {t("portfolio")}
          </h3>
          {!selected.photos.length && (
            <p className="text-gray-500 dark:text-gray-400">{t("empty")}</p>
          )}
          <div className="grid gap-4 sm:grid-cols-2">
            {selected.photos.map((f) => (
              <figure key={f.id}>
                <div className="relative aspect-square overflow-hidden rounded-xl">
                  <Image
                    src={`/api/wedding/media/${f.photo_media_id}`}
                    alt={f.name}
                    fill
                    unoptimized
                    sizes="(max-width: 640px) 90vw, 320px"
                    className="object-contain"
                  />
                </div>
                <figcaption className="mt-2 text-sm text-gray-600 dark:text-gray-300">
                  {f.caption || f.name}
                </figcaption>
              </figure>
            ))}
          </div>
        </CrewDialog>
      )}
    </section>
  );
}
