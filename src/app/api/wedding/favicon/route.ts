import { readFile } from "node:fs/promises";
import path from "node:path";
import sharp from "sharp";
import { publicConfigured, publicPhotoUrl, publicRpc } from "@/lib/crew/public";

export const dynamic = "force-dynamic";
export const runtime = "nodejs";

export async function GET() {
  const fallback = () =>
    readFile(path.join(process.cwd(), "public/images/logo-livina.png"));
  let source: Buffer;
  try {
    if (!publicConfigured) throw new Error("NO_PUBLIC_CONFIG");
    const content = await publicRpc<{
      settings: {
        favicon_media_id?: string | null;
        logo_media_id?: string | null;
      } | null;
      media: { id: string; kind: string; storage_path: string }[];
    }>("public_content");
    const icon =
      content.settings?.favicon_media_id || content.settings?.logo_media_id;
    const media = content.media.find(
      (row) => row.id === icon && row.kind === "image",
    );
    if (!media) throw new Error("NO_PUBLISHED_ICON");
    const response = await fetch(await publicPhotoUrl(media.storage_path), {
      cache: "no-store",
      redirect: "error",
      signal: AbortSignal.timeout(15000),
    });
    if (
      !response.ok ||
      Number(response.headers.get("content-length")) > 5242880
    )
      throw new Error("ICON_UNAVAILABLE");
    source = Buffer.from(await response.arrayBuffer());
    if (source.length > 5242880) throw new Error("ICON_TOO_LARGE");
  } catch {
    source = await fallback();
  }
  let png: Buffer;
  const resize = (image: Buffer) =>
    sharp(image)
      .rotate()
      .resize(96, 96, {
        fit: "contain",
        background: { r: 255, g: 255, b: 255, alpha: 0 },
      })
      .png()
      .toBuffer();
  try {
    png = await resize(source);
  } catch {
    png = await resize(await fallback());
  }
  return new Response(new Uint8Array(png), {
    headers: {
      "Content-Type": "image/png",
      "X-Content-Type-Options": "nosniff",
      "Cache-Control": "public, max-age=3600, stale-while-revalidate=86400",
    },
  });
}
