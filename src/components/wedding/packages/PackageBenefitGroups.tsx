import { packageBenefitGroups } from "@/lib/wedding/package-detail";
import type { PackageSection } from "@/lib/wedding/packages";
import styles from "./PackageDetailPage.module.css";
export default function PackageBenefitGroups({
  sections,
}: {
  sections: PackageSection[];
}) {
  return (
    <div className={styles.benefitGrid}>
      {packageBenefitGroups(sections).map((group) => (
        <section className={styles.benefitPanel} key={group.id}>
          <h3>{group.name}</h3>
          {group.sections.map((section, index) => (
            <div key={section.id} className={styles.benefitSubgroup}>
              {index > 0 && <h4>{section.name}</h4>}
              <ul>
                {section.benefits.map((line, i) => (
                  <li key={i}>{line}</li>
                ))}
              </ul>
            </div>
          ))}
        </section>
      ))}
    </div>
  );
}
