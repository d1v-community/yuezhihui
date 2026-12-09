import { useId } from "react";

type BrandMarkProps = {
  className?: string;
  /** Accessible name; omit when the mark sits next to the visible brand name. */
  title?: string;
  /**
   * `tile` is the app icon (wine tile, cream moon). `glyph` is the bare mark for
   * use beside the wordmark: the moon takes `currentColor`, the sparkle stays gold.
   */
  variant?: "tile" | "glyph";
};

// Crescent outline: an outer circle's arc closed by a second, offset circle's arc.
const MOON = "M799.2 580.7A310 310 0 1 1 484.2 206.2A246 246 0 1 0 799.2 580.7Z";
const SPARKLE = "M12 0c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12Z";

/**
 * FlowSense mark: a sleepy crescent moon (月) with a gold sparkle. Inline SVG so it
 * stays crisp at every size; mirrors assets/branding/flowsense-mark.svg (tile)
 * and flowsense-glyph.svg (glyph).
 */
export function BrandMark({ className, title, variant = "tile" }: BrandMarkProps) {
  const id = useId().replace(/:/g, "");
  const tile = variant === "tile";
  const ink = tile ? "#3A1420" : "#FBF2EC";
  return (
    <svg
      viewBox={tile ? "0 0 1024 1024" : "166 186 660 660"}
      className={className}
      role={title ? "img" : undefined}
      aria-label={title}
      aria-hidden={title ? undefined : true}
    >
      {tile ? (
        <>
          <defs>
            <linearGradient id={`${id}-tile`} x1="160" y1="0" x2="864" y2="1024" gradientUnits="userSpaceOnUse">
              <stop stopColor="#8E3A54" />
              <stop offset="1" stopColor="#571C2D" />
            </linearGradient>
          </defs>
          <rect width="1024" height="1024" rx="230" fill={`url(#${id}-tile)`} />
        </>
      ) : null}
      <path d={MOON} fill={tile ? "#FBF2EC" : "currentColor"} />
      {/* Sleeping face on the thick of the crescent */}
      <g transform="translate(354 626) rotate(-14)">
        <ellipse cx="-82" cy="30" rx="24" ry="14" fill="#F4A6A0" fillOpacity="0.85" />
        <ellipse cx="82" cy="30" rx="24" ry="14" fill="#F4A6A0" fillOpacity="0.85" />
        <path d="M-68 -6q24 24 48 0M20 -6q24 24 48 0" fill="none" stroke={ink} strokeWidth="11" strokeLinecap="round" />
        <path d="M-12 34q12 12 24 0" fill="none" stroke={ink} strokeWidth="9" strokeLinecap="round" />
      </g>
      <path transform="translate(609 303) scale(6.25)" d={SPARKLE} fill={tile ? "#F2C66A" : "#E0AE48"} />
      {tile ? <path transform="translate(792 662) scale(2.5)" d={SPARKLE} fill="#FBF2EC" /> : null}
    </svg>
  );
}

/**
 * Brand lockup: the mark, "FlowSense" in the display serif and, where the locale's
 * title carries a local name (e.g. "FlowSense · 月知会"), that name set quietly beside it.
 */
export function BrandLockup({
  title,
  className,
  markClassName = "h-[1.9rem] w-[1.9rem]",
  compact = false,
}: {
  title: string;
  className?: string;
  markClassName?: string;
  /** Hide the local name below `sm` so the header never wraps on phones. */
  compact?: boolean;
}) {
  const [primary, secondary] = title.split(" · ");
  return (
    <span className={["inline-flex items-center gap-2.5", className].filter(Boolean).join(" ")}>
      <BrandMark variant="glyph" className={["shrink-0 text-brand-wine-deep", markClassName].join(" ")} />
      <span className="whitespace-nowrap font-display text-[1.1rem] font-medium leading-none tracking-[0.01em] text-brand-ink">{primary}</span>
      {secondary ? (
        <>
          <span className={["h-3.5 w-px bg-brand-ink/25", compact ? "hidden sm:block" : ""].join(" ")} aria-hidden />
          <span
            className={[
              "whitespace-nowrap font-display text-[0.9rem] leading-none tracking-[0.14em] text-brand-ink/65",
              compact ? "hidden sm:inline" : "",
            ].join(" ")}
          >
            {secondary}
          </span>
        </>
      ) : null}
    </span>
  );
}
