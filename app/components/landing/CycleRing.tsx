import { useCallback, useRef } from "react";
import { useT } from "~/i18n/I18nProvider";
import { CycleCurve } from "./CycleCurve";

const DAYS = 28;
const TODAY = 1; // "Day 2" — the heaviest day of a typical period.
const SIZE = 520;
const C = SIZE / 2;
const R = 196;

// Illustrative flow for one cycle: period days carry intensity, a soft fertile
// window mid-cycle, everything else is quiet background rhythm.
const FLOW = [0.5, 1, 0.78, 0.52, 0.28, 0.12];
const FERTILE = new Set([11, 12, 13, 14, 15]);

const round = (n: number) => Math.round(n * 100) / 100;

function polar(angleDeg: number, radius: number) {
  const a = ((angleDeg - 90) * Math.PI) / 180;
  return [round(C + radius * Math.cos(a)), round(C + radius * Math.sin(a))] as const;
}

function arcPath(startDeg: number, endDeg: number, radius: number) {
  const [x1, y1] = polar(startDeg, radius);
  const [x2, y2] = polar(endDeg, radius);
  const large = endDeg - startDeg > 180 ? 1 : 0;
  return `M ${x1} ${y1} A ${radius} ${radius} 0 ${large} 1 ${x2} ${y2}`;
}

const STEP = 360 / DAYS;
const GAP = 1.6;
const SEGMENTS = Array.from({ length: DAYS }, (_, i) => {
  const flow = FLOW[i] ?? 0;
  const kind = flow > 0 ? "period" : FERTILE.has(i) ? "fertile" : "quiet";
  return {
    i,
    kind,
    flow,
    d: arcPath(i * STEP + GAP / 2, (i + 1) * STEP - GAP / 2, R),
  };
});

const TICKS = [0, 6, 13, 20].map((i) => {
  const [x, y] = polar(i * STEP + STEP / 2, R + 38);
  return { label: String(i + 1), x, y };
});

const TODAY_POINT = polar(TODAY * STEP + STEP / 2, R);
const MINI_CURVE = [0.06, 0.5, 1, 0.74, 0.5, 0.26, 0.1, 0.04, 0.03, 0.03];

/**
 * Hero visual: one 28-day cycle drawn as a ring. Period days glow in wine and
 * breathe, the fertile window is a soft rose, today carries a pulsing marker.
 * Floating glass chips echo the app's real logging moments.
 */
export function CycleRing({ className }: { className?: string }) {
  const t = useT();
  const rootRef = useRef<HTMLDivElement | null>(null);
  const frameRef = useRef(0);

  // Gentle pointer parallax: the ring and chips drift at different depths.
  const onPointerMove = useCallback((e: React.PointerEvent<HTMLDivElement>) => {
    const el = rootRef.current;
    if (!el || e.pointerType !== "mouse") return;
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    const { clientX, clientY } = e;
    // One style write per frame at most, so pointer moves never queue layout work.
    cancelAnimationFrame(frameRef.current);
    frameRef.current = requestAnimationFrame(() => {
      const rect = el.getBoundingClientRect();
      const dx = (clientX - rect.left) / rect.width - 0.5;
      const dy = (clientY - rect.top) / rect.height - 0.5;
      el.style.setProperty("--rx", `${Math.round(dx * -8)}px`);
      el.style.setProperty("--ry", `${Math.round(dy * -8)}px`);
      el.style.setProperty("--cx", `${Math.round(dx * 14)}px`);
      el.style.setProperty("--cy", `${Math.round(dy * 14)}px`);
    });
  }, []);

  const onPointerLeave = useCallback(() => {
    cancelAnimationFrame(frameRef.current);
    const el = rootRef.current;
    if (!el) return;
    for (const v of ["--rx", "--ry", "--cx", "--cy"]) el.style.setProperty(v, "0px");
  }, []);

  const ringDepth = { "--px": "var(--rx)", "--py": "var(--ry)" } as React.CSSProperties;
  const chipDepth = { "--px": "var(--cx)", "--py": "var(--cy)" } as React.CSSProperties;

  return (
    <div
      ref={rootRef}
      onPointerMove={onPointerMove}
      onPointerLeave={onPointerLeave}
      className={["relative mx-auto aspect-square w-full max-w-[34rem]", className].filter(Boolean).join(" ")}
    >
      {/* The ring sits on a pale, moon-like mirror */}
      <div
        aria-hidden
        className="absolute inset-[15%] rounded-full bg-[radial-gradient(circle_at_35%_30%,#FFFBF7,#F6EEF0_55%,#DCE1F5)] shadow-[0_30px_80px_rgba(95,38,50,0.22),inset_0_0_0_1px_rgba(255,255,255,0.7)]"
      />

      <div className="lp-ring-parallax absolute inset-0" style={ringDepth}>
        {/* Slowly turning inner orbit — its own GPU layer, so rotating it never repaints the ring */}
        <svg
          viewBox={`0 0 ${SIZE} ${SIZE}`}
          className="lp-layer absolute inset-0 h-full w-full motion-safe:animate-lp-spin-slow"
          aria-hidden
        >
          <circle cx={C} cy={C} r={R - 46} fill="none" stroke="rgba(36,28,31,0.16)" strokeWidth="1" strokeDasharray="2 7" />
          <circle cx={C} cy={C - (R - 46)} r="3.5" fill="#F4CE6E" />
        </svg>
        <svg viewBox={`0 0 ${SIZE} ${SIZE}`} className="relative h-full w-full overflow-visible" aria-hidden>
          <defs>
            <linearGradient id="lp-ring-wine" x1="0" y1="0" x2="1" y2="1">
              <stop offset="0%" stopColor="#B85A6A" />
              <stop offset="100%" stopColor="#5F2632" />
            </linearGradient>
          </defs>

          {SEGMENTS.map((seg) => {
            const delay = { "--lp-delay": `${200 + seg.i * 45}ms` } as React.CSSProperties;
            if (seg.kind === "period") {
              return (
                <path
                  key={seg.i}
                  d={seg.d}
                  pathLength={1}
                  fill="none"
                  stroke="url(#lp-ring-wine)"
                  strokeOpacity={0.45 + seg.flow * 0.55}
                  strokeWidth={14 + seg.flow * 14}
                  strokeLinecap="butt"
                  className="lp-seg"
                  style={delay}
                />
              );
            }
            return (
              <path
                key={seg.i}
                d={seg.d}
                pathLength={1}
                fill="none"
                stroke={seg.kind === "fertile" ? "#F4CE6E" : "#F3E6E4"}
                strokeWidth={seg.kind === "fertile" ? 12 : 8}
                strokeLinecap="butt"
                className="lp-seg"
                style={delay}
              />
            );
          })}

          {TICKS.map((tick) => (
            <text
              key={tick.label}
              x={tick.x}
              y={tick.y}
              textAnchor="middle"
              dominantBaseline="middle"
              className="fill-brand-ink/70 text-[13px] tabular-nums"
            >
              {tick.label}
            </text>
          ))}

          {/* Today marker */}
          <circle cx={TODAY_POINT[0]} cy={TODAY_POINT[1]} r="9" fill="#FAF6F2" stroke="#8C3B4D" strokeWidth="3" />
        </svg>

        <span
          aria-hidden
          className="pointer-events-none absolute h-[7%] w-[7%] -translate-x-1/2 -translate-y-1/2"
          style={{ left: `${(TODAY_POINT[0] / SIZE) * 100}%`, top: `${(TODAY_POINT[1] / SIZE) * 100}%` }}
        >
          <span className="lp-halo absolute inset-0 rounded-full bg-brand-wine/30" />
        </span>

        {/* Center readout, styled after the app's "today" card */}
        <div className="absolute inset-0 flex items-center justify-center">
          <div className="text-center">
            <div className="text-xs font-medium uppercase tracking-[0.2em] text-brand-muted">
              {t("demo.dayLabel", { day: TODAY + 1 })}
            </div>
            <div className="mt-3 text-xs text-brand-muted">{t("demo.estimatedIntensity")}</div>
            <div className="mt-1 max-w-[11rem] font-display text-4xl leading-tight text-brand-ink sm:max-w-[13rem] sm:text-5xl md:text-6xl">{t("demo.intensity.heavy")}</div>
            <div className="mx-auto mt-4 h-1.5 w-28 overflow-hidden rounded-full bg-brand-ink/10">
              <div className="h-full w-[78%] rounded-full bg-gradient-to-r from-brand-rose to-brand-wine" />
            </div>
          </div>
        </div>
      </div>

      {/* Floating glass chips — they echo real logging moments in the app */}
      <div className="lp-ring-parallax pointer-events-none absolute inset-0" style={chipDepth}>
        <div className="absolute end-[2%] top-[8%] lp-layer motion-safe:animate-lp-drift">
          <div className="flex items-center gap-2 rounded-full border border-white/70 bg-white/95 px-4 py-2.5 text-sm font-medium text-brand-ink shadow-[0_12px_32px_rgba(95,38,50,0.12)]">
            <span className="flex h-6 w-6 items-center justify-center rounded-full bg-brand-wine text-white">
              <svg viewBox="0 0 16 16" className="h-3.5 w-3.5" aria-hidden>
                <path d="M8 3v10M3 8h10" stroke="currentColor" strokeWidth="2" strokeLinecap="round" />
              </svg>
            </span>
            {t("demo.addPad")}
          </div>
        </div>

        <div className="absolute -top-[2%] start-0 w-[min(13rem,44%)] lp-layer motion-safe:animate-lp-drift [animation-delay:-2.5s]">
          <div className="rounded-2xl border border-white/70 bg-white/95 p-3 shadow-[0_18px_40px_rgba(95,38,50,0.12)]">
            <div className="text-xs font-medium text-brand-muted">{t("landing.hero.curveTitle")}</div>
            <CycleCurve values={MINI_CURVE} height={90} className="mt-1" />
          </div>
        </div>

        <div className="absolute bottom-[18%] end-0 hidden max-w-[13rem] lp-layer motion-safe:animate-lp-drift [animation-delay:-4.5s] sm:block">
          <div className="flex items-start gap-2 rounded-2xl border border-white/70 bg-white/95 px-3.5 py-3 text-xs leading-relaxed text-brand-ink shadow-[0_12px_32px_rgba(95,38,50,0.10)]">
            <span className="mt-1 h-2 w-2 shrink-0 rounded-full bg-brand-wine" aria-hidden />
            {t("demo.hint.stable")}
          </div>
        </div>
      </div>
    </div>
  );
}
