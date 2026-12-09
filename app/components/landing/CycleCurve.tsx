import { useId, useMemo } from "react";
import { monotonePath, type Point } from "./monotonePath";

type CycleCurveProps = {
  /** 0..1 values across the cycle. */
  values: number[];
  className?: string;
  height?: number;
  /** Fill the area under the curve with a soft wine gradient. */
  area?: boolean;
};

const W = 520;

function clamp01(n: number) {
  if (Number.isNaN(n)) return 0;
  return Math.max(0, Math.min(1, n));
}

/**
 * A crisp, monotone rhythm line: draws itself once, then marks its peak. Used as a small illustrative curve (hero chip).
 */
export function CycleCurve({ values, className, height = 140, area = true }: CycleCurveProps) {
  const uid = useId().replace(/:/g, "");
  const h = height;

  const { line, fill, peak } = useMemo(() => {
    const v = values.length ? values : [0, 0.1, 0.35, 0.85, 0.65, 0.4, 0.2, 0.1, 0.08, 0.06, 0.05, 0.05];
    const n = v.length;
    const pts: Point[] = v.map((raw, i) => [(i / (n - 1)) * (W - 24) + 12, (1 - clamp01(raw)) * (h - 22) + 12]);
    const d = monotonePath(pts);
    let p = 0;
    for (let i = 1; i < n; i++) if (pts[i]![1] < pts[p]![1]) p = i;
    const last = pts[n - 1]!;
    const first = pts[0]!;
    return {
      line: d,
      fill: `${d} L ${last[0]} ${h - 6} L ${first[0]} ${h - 6} Z`,
      peak: pts[p]!,
    };
  }, [values, h]);

  return (
    <div className={className}>
      <svg viewBox={`0 0 ${W} ${h}`} className="h-auto w-full" aria-hidden>
        <defs>
          <linearGradient id={`cc-line-${uid}`} x1="0" x2="1" y1="0" y2="0">
            <stop offset="0%" stopColor="#D59A91" />
            <stop offset="45%" stopColor="#8C3B4D" />
            <stop offset="100%" stopColor="#C8B6A6" />
          </linearGradient>
          <linearGradient id={`cc-area-${uid}`} x1="0" x2="0" y1="0" y2="1">
            <stop offset="0%" stopColor="#8C3B4D" stopOpacity="0.18" />
            <stop offset="100%" stopColor="#8C3B4D" stopOpacity="0" />
          </linearGradient>
        </defs>
        <line x1="12" x2={W - 12} y1={h - 6} y2={h - 6} stroke="rgba(36,28,31,0.10)" />
        {area ? <path d={fill} fill={`url(#cc-area-${uid})`} className="lp-curve-morph" /> : null}
        <path
          d={line}
          fill="none"
          stroke={`url(#cc-line-${uid})`}
          strokeWidth="3"
          strokeLinecap="round"
          strokeLinejoin="round"
          pathLength={1}
          className="lp-curve-draw"
        />
        <circle
          cx={peak[0]}
          cy={peak[1]}
          r="5"
          fill="#FAF6F2"
          stroke="#8C3B4D"
          strokeWidth="2.5"
          className="lp-curve-dot"
          style={{ "--lp-delay": "1600ms" } as React.CSSProperties}
        />
      </svg>
    </div>
  );
}
