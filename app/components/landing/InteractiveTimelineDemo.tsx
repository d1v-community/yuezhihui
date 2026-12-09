import { useEffect, useMemo, useRef, useState } from "react";
import { useT } from "~/i18n/I18nProvider";
import { FlowChart } from "./FlowChart";

type DayRecord = {
  bleeding: boolean;
  intensity: 0 | 1 | 2 | 3;
  pads: number;
  tampons: number;
};

// A typical period: starts moderate, peaks on day 2, tapers to spotting by day 6.
const TYPICAL_FLOW = [0.42, 0.92, 0.68, 0.5, 0.26, 0.1];

function baseFlow(dayIndex: number) {
  return TYPICAL_FLOW[dayIndex] ?? 0;
}

function flowToIntensity(flow: number): DayRecord["intensity"] {
  if (flow < 0.12) return 0;
  if (flow < 0.32) return 1;
  if (flow < 0.62) return 2;
  return 3;
}

function computeFlowValue(dayIndex: number, r: DayRecord) {
  if (!r.bleeding) return 0;
  // The day's own rhythm sets the floor; logged intensity and product changes shape the rest.
  const base = baseFlow(dayIndex) * 0.6;
  const logged = (r.intensity / 3) * 0.34;
  const products = (r.pads + r.tampons) * 0.02;
  return Math.max(0, Math.min(1, base + logged + products));
}

function cloneRecords(records: DayRecord[]) {
  return records.map((r) => ({ ...r }));
}

export function InteractiveTimelineDemo({ className }: { className?: string } = {}) {
  const t = useT();
  const days = 28;
  const intensityLabels = [
    t("demo.intensity.none"),
    t("demo.intensity.light"),
    t("demo.intensity.medium"),
    t("demo.intensity.heavy"),
  ] as const;
  const [selected, setSelected] = useState(1);
  const [records, setRecords] = useState<DayRecord[]>(
    Array.from({ length: days }, (_, i) => {
      const f = baseFlow(i);
      return {
        bleeding: f >= 0.08,
        intensity: flowToIntensity(f),
        pads: f >= 0.25 ? 2 : f >= 0.12 ? 1 : 0,
        tampons: 0,
      };
    }),
  );
  const [lastSubmitted, setLastSubmitted] = useState<DayRecord[]>(() => cloneRecords(records));
  const [submitState, setSubmitState] = useState<"idle" | "submitting" | "success">("idle");

  const dirty = useMemo(() => {
    for (let i = 0; i < records.length; i++) {
      const a = records[i]!;
      const b = lastSubmitted[i]!;
      if (
        a.bleeding !== b.bleeding ||
        a.intensity !== b.intensity ||
        a.pads !== b.pads ||
        a.tampons !== b.tampons
      ) return true;
    }
    return false;
  }, [records, lastSubmitted]);

  const curveValues = useMemo(
    () => records.map((r, i) => computeFlowValue(i, r)),
    [records],
  );

  const timelineRef = useRef<HTMLDivElement | null>(null);
  const dragRef = useRef<{ active: boolean; startX: number; startScrollLeft: number } | null>(null);

  useEffect(() => {
    const el = timelineRef.current;
    if (!el) return;
    const activeItem = el.querySelector<HTMLButtonElement>(`button[data-day="${selected}"]`);
    if (!activeItem) return;
    // Scroll only the timeline strip; scrollIntoView would also scroll the
    // whole page and yank visitors from the hero down to the demo on load.
    const left = activeItem.offsetLeft - (el.clientWidth - activeItem.offsetWidth) / 2;
    el.scrollTo({ left, behavior: "smooth" });
  }, [selected]);

  const updateDay = (patch: Partial<DayRecord>) => {
    setRecords((prev) => {
      const next = prev.slice();
      next[selected] = { ...next[selected]!, ...patch };
      return next;
    });
  };

  const onSubmit = async () => {
    if (!dirty || submitState === "submitting") return;
    setSubmitState("submitting");
    await new Promise((r) => setTimeout(r, 750));
    setLastSubmitted(cloneRecords(records));
    setSubmitState("success");
    window.setTimeout(() => setSubmitState("idle"), 1200);
  };

  const selectedRecord = records[selected]!;

  return (
    <div
      className={
        className ?? "rounded-3xl border border-black/5 bg-white/70 backdrop-blur p-5 shadow-[0_24px_70px_rgba(43,43,43,0.08)]"
      }
    >
      <div className="flex items-center justify-between gap-3">
        <div>
          <div className="text-lg font-semibold tracking-tight text-brand-text">{t("demo.title")}</div>
        </div>
        <button
          type="button"
          onClick={onSubmit}
          className={[
            "inline-flex items-center gap-1.5 rounded-full px-4 py-2 text-sm font-medium transition",
            dirty && submitState === "idle" ? "motion-safe:animate-lp-breathe" : "",
            submitState === "submitting" ? "opacity-70 cursor-wait" : "",
            submitState === "success" ? "lp-ripple lp-pop" : "",
            "bg-brand-wine text-white hover:bg-brand-wine-deep",
          ].filter(Boolean).join(" ")}
          aria-live="polite"
        >
          {submitState === "submitting" ? (
            <span className="h-3.5 w-3.5 animate-spin rounded-full border-2 border-white/30 border-t-white" aria-hidden />
          ) : null}
          {submitState === "success" ? (
            <svg viewBox="0 0 16 16" className="h-4 w-4" aria-hidden>
              <path
                d="M3.5 8.5 6.5 11.5 12.5 4.5"
                fill="none"
                stroke="currentColor"
                strokeWidth="2"
                strokeLinecap="round"
                strokeLinejoin="round"
                pathLength={1}
                className="lp-check"
              />
            </svg>
          ) : null}
          {submitState === "submitting" ? t("demo.submitting") : submitState === "success" ? t("demo.submitted") : t("demo.submit")}
        </button>
      </div>

      <div className="mt-4">
        <FlowChart
          values={curveValues}
          selected={selected}
          onSelect={setSelected}
          selectedLabel={selectedRecord.bleeding ? intensityLabels[selectedRecord.intensity] : intensityLabels[0]}
          className="rounded-2xl border border-brand-ink/[0.05] bg-gradient-to-b from-white to-brand-blush/30 px-2 pt-2"
        />
        <div className="mt-2 text-xs text-brand-muted">
          {t("demo.curveCaption")}
        </div>
      </div>

      <div className="mt-5">
        <div className="flex items-center justify-between gap-3">
          <div className="text-sm font-medium text-brand-text">{t("demo.timelineTitle", { days })}</div>
          <div className="text-xs text-brand-muted">{t("demo.dayLabel", { day: selected + 1 })}</div>
        </div>

        <div
          ref={timelineRef}
          className="relative mt-2 flex gap-2 overflow-x-auto pb-2 [-webkit-overflow-scrolling:touch]"
          onPointerDown={(e) => {
            const el = timelineRef.current;
            if (!el) return;
            (e.currentTarget as HTMLDivElement).setPointerCapture(e.pointerId);
            dragRef.current = { active: true, startX: e.clientX, startScrollLeft: el.scrollLeft };
          }}
          onPointerMove={(e) => {
            const el = timelineRef.current;
            const drag = dragRef.current;
            if (!el || !drag?.active) return;
            el.scrollLeft = drag.startScrollLeft - (e.clientX - drag.startX);
          }}
          onPointerUp={() => {
            if (dragRef.current) dragRef.current.active = false;
          }}
          onPointerCancel={() => {
            if (dragRef.current) dragRef.current.active = false;
          }}
        >
          {Array.from({ length: days }, (_, i) => {
            const active = i === selected;
            const f = curveValues[i] ?? 0;
            return (
              <button
                key={i}
                type="button"
                data-day={i}
                onClick={() => setSelected(i)}
                className={[
                  "shrink-0 rounded-2xl border px-3 py-2 text-left transition",
                  active ? "border-brand-wine/40 bg-brand-blush shadow-[0_6px_16px_rgba(140,59,77,0.12)]" : "border-black/5 bg-white hover:bg-brand-primary/35",
                ].join(" ")}
              >
                <div className="text-xs text-brand-muted">{t("demo.dayLabel", { day: i + 1 })}</div>
                <div className="mt-1 h-1.5 w-14 rounded-full bg-black/5">
                  <div
                    className="h-1.5 rounded-full bg-gradient-to-r from-brand-rose to-brand-wine transition-[width] duration-500 ease-in-out"
                    style={{ width: `${Math.round(f * 100)}%` }}
                  />
                </div>
              </button>
            );
          })}
        </div>

        <div className="mt-4 grid gap-4 md:grid-cols-2">
          <div className="rounded-2xl border border-black/5 bg-white p-4">
            <div className="text-sm font-medium text-brand-text">{t("demo.todayRecord")}</div>

            <div className="mt-3 flex items-center justify-between gap-3">
              <div className="text-sm text-brand-text">{t("demo.bleedingQuestion")}</div>
              <button
                type="button"
                onClick={() => updateDay({ bleeding: !selectedRecord.bleeding })}
                className={[
                  "relative h-8 w-14 rounded-full border transition",
                  selectedRecord.bleeding ? "border-brand-wine bg-brand-wine" : "border-black/10 bg-black/[0.03]",
                ].join(" ")}
                aria-pressed={selectedRecord.bleeding}
                aria-label={t("demo.bleedingQuestion")}
              >
                <span
                  className={[
                    "absolute top-1 left-1 h-6 w-6 rounded-full bg-white shadow transition-transform",
                    selectedRecord.bleeding ? "translate-x-6" : "translate-x-0",
                  ].join(" ")}
                />
                {/* subtle "diffusion" highlight */}
                <span
                  className={[
                    "pointer-events-none absolute inset-0 rounded-full transition",
                    selectedRecord.bleeding ? "bg-brand-secondary/25" : "bg-transparent",
                  ].join(" ")}
                  style={{ transform: selectedRecord.bleeding ? "scale(1)" : "scale(0.96)" }}
                />
              </button>
            </div>

            <div className="mt-4">
              <div className="text-sm text-brand-text">{t("demo.intensity")}</div>
              <div className="mt-2 flex flex-wrap gap-2">
                {([
                  { v: 0 as const, label: intensityLabels[0] },
                  { v: 1 as const, label: intensityLabels[1] },
                  { v: 2 as const, label: intensityLabels[2] },
                  { v: 3 as const, label: intensityLabels[3] },
                ] as const).map((it) => (
                  <button
                    key={it.v}
                    type="button"
                    onClick={() => updateDay({ intensity: it.v, bleeding: it.v === 0 ? false : true })}
                    className={[
                      "rounded-full border px-3 py-1.5 text-sm transition",
                      selectedRecord.intensity === it.v
                        ? "border-brand-wine bg-brand-wine text-white"
                        : "border-black/10 bg-white text-brand-muted hover:bg-brand-primary/35",
                    ].join(" ")}
                  >
                    {it.label}
                  </button>
                ))}
              </div>
            </div>

            <div className="mt-4">
              <div className="text-sm text-brand-text">{t("demo.products")}</div>
              <div className="mt-2 flex flex-wrap gap-2">
                <button
                  type="button"
                  onClick={() => updateDay({ pads: selectedRecord.pads + 1 })}
                  className="rounded-full border border-black/10 bg-white px-3 py-1.5 text-sm text-brand-muted hover:bg-brand-primary/35 transition"
                >
                  {t("demo.addPad")}
                </button>
                <button
                  type="button"
                  onClick={() => updateDay({ tampons: selectedRecord.tampons + 1 })}
                  className="rounded-full border border-black/10 bg-white px-3 py-1.5 text-sm text-brand-muted hover:bg-brand-primary/35 transition"
                >
                  {t("demo.addTampon")}
                </button>
                <button
                  type="button"
                  onClick={() => updateDay({ pads: 0, tampons: 0 })}
                  className="rounded-full border border-black/10 bg-white px-3 py-1.5 text-sm text-brand-muted hover:bg-brand-primary/35 transition"
                >
                  {t("demo.clear")}
                </button>
              </div>
            </div>
          </div>

          <div className="rounded-2xl border border-black/5 bg-gradient-to-br from-brand-blush/70 to-brand-primary/60 p-4">
            <div className="text-sm font-medium text-brand-text">{t("demo.feedbackTitle")}</div>
            <div className="mt-2 text-sm text-brand-muted leading-relaxed">
              {t("demo.feedbackBody")}
            </div>

            <div className="mt-4 grid gap-3">
              <div className="rounded-xl bg-white/70 border border-black/5 p-3">
                <div className="text-xs text-brand-muted">{t("demo.estimatedIntensity")}</div>
                <div className="mt-1 text-lg font-semibold text-brand-text">
                  {selectedRecord.bleeding ? intensityLabels[selectedRecord.intensity] : intensityLabels[0]}
                </div>
              </div>
              <div className="rounded-xl bg-white/70 border border-black/5 p-3">
                <div className="text-xs text-brand-muted">{t("demo.productCount")}</div>
                <div className="mt-1 text-sm text-brand-text">
                  {t("demo.productCountValue", { pads: selectedRecord.pads, tampons: selectedRecord.tampons })}
                </div>
              </div>
              <div className="rounded-xl bg-white/70 border border-black/5 p-3">
                <div className="text-xs text-brand-muted">{t("demo.hintTitle")}</div>
                <div className="mt-1 text-sm text-brand-text">
                  {computeFlowValue(selected, selectedRecord) > 0.75
                    ? t("demo.hint.high")
                    : computeFlowValue(selected, selectedRecord) > 0.35
                      ? t("demo.hint.stable")
                      : t("demo.hint.incomplete")}
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}

