import { useMemo } from "react";

type SloganRevealProps = {
  lines: string[];
  className?: string;
  /**
   * Delay between characters in ms.
   */
  staggerMs?: number;
};

/**
 * Split a line into animatable units. Space-separated scripts (Latin, Arabic, Devanagari…)
 * animate per word so letters keep their shaping and spaces survive `inline-block`;
 * scripts without spaces (CJK, Thai) animate per grapheme.
 */
function splitUnits(line: string): string[] {
  if (/\s/.test(line)) return line.split(/(\s+)/).filter(Boolean);
  const Segmenter = (Intl as unknown as { Segmenter?: new (l?: string, o?: { granularity: "grapheme" }) => { segment(s: string): Iterable<{ segment: string }> } }).Segmenter;
  if (Segmenter) return Array.from(new Segmenter(undefined, { granularity: "grapheme" }).segment(line), (s) => s.segment);
  return Array.from(line);
}

export function SloganReveal({ lines, className, staggerMs = 42 }: SloganRevealProps) {
  const linesKey = lines.join("\n");
  const chars = useMemo(() => {
    const out: Array<{ kind: "char"; ch: string } | { kind: "space"; ch: string } | { kind: "br" }> = [];
    const all = linesKey.split("\n");
    for (let i = 0; i < all.length; i++) {
      const line = all[i] ?? "";
      for (const ch of splitUnits(line)) out.push(/^\s+$/.test(ch) ? { kind: "space", ch: " " } : { kind: "char", ch });
      if (i !== all.length - 1) out.push({ kind: "br" });
    }
    return out;
  }, [linesKey]);

  let charIndex = 0;
  return (
    <h1 className={className}>
      {chars.map((item, i) => {
        if (item.kind === "br") return <br key={`br-${i}`} />;
        if (item.kind === "space") return item.ch;
        const delay = charIndex++ * staggerMs;
        return (
          <span key={`ch-${i}`} className="lp-slogan-char" style={{ animationDelay: `${delay}ms` }}>
            {item.ch}
          </span>
        );
      })}
    </h1>
  );
}

