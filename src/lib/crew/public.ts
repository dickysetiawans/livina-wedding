import "server-only";
import type { PublicCrewMember } from "./types";

// Provider changes require a Vercel rebuild. Never fall back across databases.
const provider = process.env.NEXT_PUBLIC_BACKEND_PROVIDER || "supabase";
const base = (
  provider === "go"
    ? process.env.NEXT_PUBLIC_GO_API_URL || ""
    : process.env.NEXT_PUBLIC_SUPABASE_URL || ""
).replace(/\/$/, "");
const key =
  provider === "go"
    ? "go-public"
    : process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY || "";
export const publicConfigured = Boolean(
  ["go", "supabase"].includes(provider) &&
  base &&
  key &&
  !key.startsWith("sb_secret_"),
);

export async function publicRpc<T>(
  name:
    | "public_crew"
    | "public_crew_photo"
    | "public_content"
    | "public_template"
    | "public_vendors"
    | "public_films"
    | "public_gallery",
  body: object = {},
  timeoutMs = 15000,
): Promise<T> {
  const response = await fetch(`${base}/rest/v1/rpc/${name}`, {
    method: "POST",
    headers: {
      apikey: key,
      "Content-Type": "application/json",
      "Content-Profile": "organizer",
      "Accept-Profile": "organizer",
    },
    body: JSON.stringify(body),
    cache: "no-store",
    signal: AbortSignal.timeout(timeoutMs),
  });
  if (!response.ok) throw new Error("PUBLIC_CREW_UNAVAILABLE");
  return response.json() as Promise<T>;
}
export async function publicCrew(): Promise<{
  members: PublicCrewMember[];
  failed: boolean;
}> {
  if (!publicConfigured) return { members: [], failed: false };
  try {
    return {
      members: await publicRpc<PublicCrewMember[]>("public_crew"),
      failed: false,
    };
  } catch {
    return { members: [], failed: true };
  }
}
export async function publicPhotoUrl(
  path: string,
  signal = AbortSignal.timeout(15000),
): Promise<string> {
  const safePath = path.split("/").map(encodeURIComponent).join("/");
  const response = await fetch(
    `${base}/storage/v1/object/sign/organizer-media/${safePath}`,
    {
      method: "POST",
      headers: { apikey: key, "Content-Type": "application/json" },
      body: JSON.stringify({ expiresIn: 60 }),
      cache: "no-store",
      signal,
    },
  );
  if (!response.ok) throw new Error("PUBLIC_PHOTO_UNAVAILABLE");
  const data = (await response.json()) as { signedURL: string };
  const target = new URL(`${base}/storage/v1${data.signedURL}`);
  if (target.origin !== new URL(base).origin)
    throw new Error("PUBLIC_PHOTO_UNAVAILABLE");
  return target.href;
}
