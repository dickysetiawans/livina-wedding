import "server-only";
import sharp from "sharp";
import { publicPhotoUrl, publicRpc } from "@/lib/crew/public";
import type { PdfImage } from "./package-pdf";
import type { WeddingPackage } from "./packages";

export async function packagePdfImages(
  packages: WeddingPackage[],
  signal: AbortSignal,
) {
  const ids = new Set<string>();
  for (const item of packages) {
    if (item.background_media_id) ids.add(item.background_media_id);
    for (const photo of item.photos?.slice(0, 3) ?? [])
      ids.add(photo.photo_media_id);
  }
  const images = new Map<string, PdfImage>();
  if (!ids.size) return images;

  let media: { id: string; kind: string; storage_path: string }[];
  try {
    ({ media } = await publicRpc<{ media: typeof media }>(
      "public_content",
      {},
      4000,
    ));
  } catch {
    return images;
  }
  const candidates = (media ?? []).filter(
    (item) => item.kind === "image" && ids.has(item.id),
  );
  const deadline = AbortSignal.any([signal, AbortSignal.timeout(7000)]);
  let remainingBytes = 3_000_000;

  for (
    let offset = 0;
    offset < candidates.length && !deadline.aborted && remainingBytes > 0;
    offset += 5
  ) {
    await Promise.all(
      candidates.slice(offset, offset + 5).map(async (item) => {
        try {
          const response = await fetch(
            await publicPhotoUrl(item.storage_path, deadline),
            {
              signal: deadline,
              redirect: "error",
              cache: "no-store",
            },
          );
          if (
            !response.ok ||
            Number(response.headers.get("content-length")) > 5_242_880
          )
            return;
          const bytes = await response.arrayBuffer();
          if (bytes.byteLength > 5_242_880) return;
          const { data, info } = await sharp(Buffer.from(bytes), {
            limitInputPixels: 8_000_000,
          })
            .rotate()
            .resize({
              width: 800,
              height: 800,
              fit: "inside",
              withoutEnlargement: true,
            })
            .flatten({ background: "#fff" })
            .toColourspace("srgb")
            .jpeg({ quality: 72 })
            .toBuffer({ resolveWithObject: true });
          if (data.length > remainingBytes) return;
          remainingBytes -= data.length;
          images.set(item.id, {
            jpeg: data,
            width: info.width,
            height: info.height,
          });
        } catch {
          // A missing photo must not prevent the price list from downloading.
        }
      }),
    );
  }
  return images;
}
