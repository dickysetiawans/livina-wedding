"use client";
import Image from "next/image";
import { useState } from "react";
import { useModal } from "@/hooks/useModal";
import CrewDialog from "@/components/crew/CrewDialog";
import { useTranslations } from "next-intl";
import type { WeddingPackage, PackageVariant } from "@/lib/wedding/packages";
import styles from "./PackageShowcase.module.css";
interface Props {
  item: WeddingPackage;
  onSelect: (variant: PackageVariant) => void;
  selectedId?: string;
}
export default function PackageDetails({ item, onSelect, selectedId }: Props) {
  const t = useTranslations("weddingPackages");
  const modal = useModal();
  const [search, setSearch] = useState("");
  const [pax, setPax] = useState("");
  const [region, setRegion] = useState("");
  const variants = item.variants ?? [];
  const money = (value: number) =>
    new Intl.NumberFormat("id-ID", {
      style: "currency",
      currency: "IDR",
      maximumFractionDigits: 0,
    }).format(value);
  const visible = variants.filter(
    (row) =>
      (!pax || String(row.pax) === pax) &&
      (!region || row.region === region) &&
      `${row.name} ${row.venue_name ?? ""} ${row.region ?? ""}`
        .toLocaleLowerCase()
        .includes(search.toLocaleLowerCase()),
  );
  if (!variants.length && !item.sections?.length && !item.vendors?.length)
    return null;
  return (
    <>
      <button
        type="button"
        className={styles.cardAction}
        onClick={modal.openModal}
      >
        {t("details")}
      </button>
      {modal.isOpen && (
        <CrewDialog title={item.name} onClose={modal.closeModal}>
          <div className={styles.catalogDetails}>
            {item.sections?.map((section) => (
              <section key={section.id}>
                <h4>{section.name}</h4>
                <ul>
                  {section.benefits.map((text, i) => (
                    <li key={i}>{text}</li>
                  ))}
                </ul>
              </section>
            ))}
            {variants.length > 0 && (
              <section>
                <h4>{t("variants")}</h4>
                <div className={styles.catalogFilters}>
                  <input
                    aria-label={t("searchOffers")}
                    placeholder={t("searchOffers")}
                    value={search}
                    onChange={(e) => setSearch(e.target.value)}
                  />
                  <select
                    aria-label={t("allPax")}
                    value={pax}
                    onChange={(e) => setPax(e.target.value)}
                  >
                    <option value="">{t("allPax")}</option>
                    {[...new Set(variants.map((v) => v.pax))]
                      .sort((a, b) => a - b)
                      .map((n) => (
                        <option key={n} value={n}>
                          {n ? t("pax", { count: n }) : t("unknownPax")}
                        </option>
                      ))}
                  </select>
                  <select
                    aria-label={t("region")}
                    value={region}
                    onChange={(e) => setRegion(e.target.value)}
                  >
                    <option value="">{t("allRegions")}</option>
                    {[
                      ...new Set(variants.map((v) => v.region).filter(Boolean)),
                    ].map((r) => (
                      <option key={r} value={r!}>
                        {r}
                      </option>
                    ))}
                  </select>
                </div>
                <div className={styles.variantList}>
                  {visible.map((v) => (
                    <label key={v.id} className={styles.variant}>
                      <input
                        type="radio"
                        name={`variant-${item.id}`}
                        checked={selectedId === v.id}
                        onChange={() => {
                          onSelect(v);
                          modal.closeModal();
                        }}
                      />
                      <span>
                        <strong>{v.venue_name || v.name}</strong>
                        <small>
                          {v.pax ? t("pax", { count: v.pax }) : t("unknownPax")}
                          {v.region ? `  -  ${v.region}` : ""}
                        </small>
                        {v.notes && <small>{v.notes}</small>}
                        <strong>{money(v.price)}</strong>
                      </span>
                    </label>
                  ))}
                </div>
                {!visible.length && <p>{t("noOffers")}</p>}
              </section>
            )}
            {!!item.vendors?.length && (
              <section>
                <h4>{t("vendors")}</h4>
                {item.vendors.map((v) => (
                  <div className={styles.vendor} key={v.id}>
                    {v.photo_media_id && (
                      <Image
                        src={`/api/wedding/media/${v.photo_media_id}`}
                        alt={v.name}
                        width={120}
                        height={120}
                        unoptimized
                        className={styles.vendorPhoto}
                      />
                    )}
                    <strong>
                      {v.category} - {v.name}
                    </strong>
                    <p>
                      {v.is_included
                        ? t("included")
                        : `${t("upgrade")} ${money(v.price)}`}
                    </p>
                    {v.instagram && <p>{v.instagram}</p>}
                    {v.description && <p>{v.description}</p>}
                    {v.notes && v.notes !== v.description && <p>{v.notes}</p>}
                  </div>
                ))}
              </section>
            )}
          </div>
        </CrewDialog>
      )}
    </>
  );
}
