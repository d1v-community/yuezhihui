import { useEffect, useId, useRef, useState } from "react";
import { useT } from "~/i18n/I18nProvider";
import { monotonePath, type Point } from "./monotonePath";

type FlowChartProps = {
  /** 0..1 flow per day. */
  values: number[];
  selected: number;
  onSelect: (day: number) => void;
  /** Text for the selected day's bubble, e.g. the intensity label. */
  selectedLabel: string;
  className?: string;
};

const W = 840;
const H = 230;
const PAD_X = 14;
const TOP = 46; // room for the bubble
const BASE = H - 34; // baseline; below it sit the phase strip and day ticks
const PLOT_H = BASE - TOP;
const TICKS = [0, 6, 13, 20, 27];
const LOAD_MS = 950;

// Mid-cycle markers for a 28-day cycle (0-based days).
const FERTILE_FROM = 9;
const FERTILE_TO = 14;
const OVULATION = 13;

// Ghost shape shown while the chart "loads".
const SKELETON = [0.4, 0.82, 0.62, 0.44, 0.24, 0.1];

const r2 = (n: number) => Math.round(n * 100) / 100;

/**
 * 28-day flow chart: one rounded column per day plus a monotone curve across
 * the column tops. Columns are tappable; the selected day gets a guide line
 * and a bubble. Heights morph smoothly as the record changes.
 *
 * It loads when scrolled into view: a shimmering skeleton first, then the
 * columns rise day by day and the curve draws itself across them.
 */
export function FlowChart({ values, selected, onSelect, selectedLabel, className }: FlowChartProps) {
  const t = useT();
  const uid = useId().replace(/:/g, "");
  const rootRef = useRef<HTMLDivElement | null>(null);
  const [hover, setHover] = useState<number | null>(null);
  const [phase, setPhase] = useState<"idle" | "loading" | "ready">("idle");
  const n = values.length;
  const col = (W - PAD_X * 2) / n;
  const barW = Math.min(14, col * 0.46);
  const cx = (i: number) => r2(PAD_X + col * i + col / 2);
  const top = (v: number) => r2(BASE - Math.max(0, Math.min(1, v)) * PLOT_H);

  useEffect(() => {
    const el = rootRef.current;
    if (!el) return;
    let timer = 0;
    const obs = new IntersectionObserver(
      (entries) => {
        if (!entries.some((e) => e.isIntersecting)) return;
        obs.disconnect();
        if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
          setPhase("ready");
          return;
        }
        setPhase("loading");
        timer = window.setTimeout(() => setPhase("ready"), LOAD_MS);
      },
      { threshold: 0.35 },
    );
    obs.observe(el);
    return () => {
      obs.disconnect();
      window.clearTimeout(timer);
    };
  }, []);

  const ready = phase === "ready";
  const points: Point[] = values.map((v, i) => [cx(i), top(v)]);
  const line = monotonePath(points);
  const area = `${line} L ${cx(n - 1)} ${BASE} L ${cx(0)} ${BASE} Z`;

  const sx = cx(selected);
  const sy = top(values[selected] ?? 0);
  const bubbleText = `${t("demo.dayLabel", { day: selected + 1 })} · ${selectedLabel}`;
  const bubbleW = Math.max(84, bubbleText.length * 9 + 28);
  const bubbleX = Math.min(Math.max(sx - bubbleW / 2, 4), W - bubbleW - 4);

  const lastBleed = values.reduce((last, v, i) => (v > 0.02 ? i : last), -1);
  const showCycleMarks = n === 28;
  const stripY = BASE + 5;

  return (
    <div ref={rootRef} className={className}>
      <svg
        viewBox={`0 0 ${W} ${H}`}
        className="h-auto w-full select-none"
        role="group"
        aria-label={t("demo.timelineTitle", { days: n })}
        aria-busy={!ready}
      >
        <defs>
          <linearGradient id={`fc-bar-${uid}`} x1="0" x2="0" y1="0" y2="1">
            <stop offset="0%" stopColor="#8C3B4D" />
            <stop offset="100%" stopColor="#D59A91" />
          </linearGradient>
          <linearGradient id={`fc-area-${uid}`} x1="0" x2="0" y1="0" y2="1">
            <stop offset="0%" stopColor="#8C3B4D" stopOpacity="0.16" />
            <stop offset="100%" stopColor="#8C3B4D" stopOpacity="0" />
          </linearGradient>
          <linearGradient id={`fc-scan-${uid}`} x1="0" x2="1" y1="0" y2="0">
            <stop offset="0%" stopColor="#8C3B4D" stopOpacity="0" />
            <stop offset="50%" stopColor="#8C3B4D" stopOpacity="0.14" />
            <stop offset="100%" stopColor="#8C3B4D" stopOpacity="0" />
          </linearGradient>
        </defs>

        {/* Quiet reference: midline + baseline */}
        <line x1={PAD_X} x2={W - PAD_X} y1={TOP + PLOT_H / 2} y2={TOP + PLOT_H / 2} stroke="rgba(36,28,31,0.06)" strokeDasharray="2 6" />
        <line x1={PAD_X} x2={W - PAD_X} y1={BASE} y2={BASE} stroke="rgba(36,28,31,0.12)" />

        {!ready ? (
          /* Loading: ghost columns shimmer in a wave while a soft scan passes over. */
          <g aria-hidden>
            {Array.from({ length: n }, (_, i) => {
              const h = Math.max((SKELETON[i] ?? 0) * PLOT_H, 0);
              const delay = { "--fc-delay": `${i * 45}ms` } as React.CSSProperties;
              return h > 0.5 ? (
                <rect
                  key={i}
                  x={r2(cx(i) - barW / 2)}
                  y={r2(BASE - h)}
                  width={r2(barW)}
                  height={r2(h)}
                  rx={r2(barW / 2)}
                  fill="#8C3B4D"
                  className="fc-skel"
                  style={delay}
                />
              ) : (
                <circle key={i} cx={cx(i)} cy={BASE - 4} r="2" fill="#8C3B4D" className="fc-skel" style={delay} />
              );
            })}
            {phase === "loading" ? (
              <rect x={0} y={TOP - 10} width={160} height={PLOT_H + 10} fill={`url(#fc-scan-${uid})`} className="fc-scan" />
            ) : null}
          </g>
        ) : (
          <>
            <path d={area} fill={`url(#fc-area-${uid})`} className="fc-morph fc-fade" />

            {values.map((v, i) => {
              const active = i === selected;
              const hot = active || i === hover;
              const h = Math.max(v * PLOT_H, 0);
              return (
                <g key={i}>
                  {h > 0.5 ? (
                    <rect
                      x={r2(cx(i) - barW / 2)}
                      y={r2(BASE - h)}
                      width={r2(barW)}
                      height={r2(h)}
                      rx={r2(barW / 2)}
                      fill={active ? "#5F2632" : `url(#fc-bar-${uid})`}
                      fillOpacity={active ? 1 : hot ? 0.9 : 0.35 + v * 0.45}
                      className="fc-bar"
                      style={{ "--fc-delay": `${i * 70}ms` } as React.CSSProperties}
                    />
                  ) : (
                    <circle
                      cx={cx(i)}
                      cy={BASE - 4}
                      r={hot ? 3 : 2}
                      fill={hot ? "#8C3B4D" : "rgba(36,28,31,0.18)"}
                      className="fc-dot"
                      style={{ "--fc-delay": `${300 + i * 22}ms` } as React.CSSProperties}
                    />
                  )}
                </g>
              );
            })}

            <path
              d={line}
              pathLength={1}
              fill="none"
              stroke="#8C3B4D"
              strokeWidth="2"
              strokeLinecap="round"
              strokeLinejoin="round"
              className="fc-morph fc-draw"
            />

            {/* Cycle strip: period days, then the fertile window with ovulation marked. */}
            {showCycleMarks ? (
              <g className="fc-fade" aria-hidden>
                {lastBleed >= 0 ? (
                  <rect x={r2(PAD_X + 3)} y={stripY} width={r2(col * (lastBleed + 1) - 6)} height={4} rx={2} fill="#8C3B4D" fillOpacity="0.55" />
                ) : null}
                <rect
                  x={r2(PAD_X + col * FERTILE_FROM + 3)}
                  y={stripY}
                  width={r2(col * (FERTILE_TO - FERTILE_FROM + 1) - 6)}
                  height={4}
                  rx={2}
                  fill="#F4CE6E"
                />
                <circle cx={cx(OVULATION)} cy={stripY + 2} r="5" fill="#FAF6F2" stroke="#E0B040" strokeWidth="2" />
              </g>
            ) : null}

            {/* Selected-day guide, marker and bubble */}
            <g className="fc-pop">
              <g className="fc-guide" style={{ transform: `translateX(${sx}px)` }}>
                <line x1={0} x2={0} y1={TOP - 6} y2={BASE} stroke="#8C3B4D" strokeOpacity="0.35" strokeDasharray="3 4" />
              </g>
              <circle cx={sx} cy={sy} r="9" fill="#8C3B4D" fillOpacity="0.15" className="fc-morph-dot" />
              <circle cx={sx} cy={sy} r="4.5" fill="#FAF6F2" stroke="#8C3B4D" strokeWidth="2.5" className="fc-morph-dot" />
              <g className="fc-guide" style={{ transform: `translateX(${bubbleX}px)` }}>
                <rect x={0} y={6} width={bubbleW} height={28} rx={14} fill="#241C1F" />
                <text x={bubbleW / 2} y={20} textAnchor="middle" dominantBaseline="central" fill="#FAF6F2" className="text-[13px] font-medium">
                  {bubbleText}
                </text>
              </g>
            </g>
          </>
        )}

        {TICKS.filter((i) => i < n).map((i) => (
          <text key={i} x={cx(i)} y={H - 8} textAnchor="middle" className="fill-brand-muted text-[12px] tabular-nums">
            {i + 1}
          </text>
        ))}

        {/* Hit areas: whole column is tappable */}
        {ready
          ? values.map((_, i) => (
              <rect
                key={`hit-${i}`}
                x={r2(PAD_X + col * i)}
                y={TOP - 10}
                width={r2(col)}
                height={BASE - TOP + 10}
                fill="transparent"
                className="cursor-pointer outline-none"
                role="button"
                tabIndex={-1}
                aria-label={t("demo.dayLabel", { day: i + 1 })}
                onClick={() => onSelect(i)}
                onPointerEnter={() => setHover(i)}
                onPointerLeave={() => setHover((h) => (h === i ? null : h))}
              />
            ))
          : null}
      </svg>
    </div>
  );
}
