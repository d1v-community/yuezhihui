export type Point = readonly [number, number];

const r = (n: number) => Math.round(n * 100) / 100;

/**
 * Monotone cubic interpolation (Fritsch–Carlson).
 *
 * Unlike naive Bézier smoothing it never overshoots between points, so a flow
 * curve stays at zero on quiet days and peaks exactly at the highest day —
 * no kinks, no phantom bumps. Coordinates are rounded so SSR and hydration
 * produce identical path strings.
 */
export function monotonePath(points: readonly Point[]): string {
  const n = points.length;
  if (n === 0) return "";
  if (n === 1) return `M ${r(points[0]![0])} ${r(points[0]![1])}`;

  const dx: number[] = [];
  const slope: number[] = [];
  for (let i = 0; i < n - 1; i++) {
    const [x0, y0] = points[i]!;
    const [x1, y1] = points[i + 1]!;
    dx.push(x1 - x0);
    slope.push((y1 - y0) / (x1 - x0));
  }

  const tangent: number[] = new Array(n);
  tangent[0] = slope[0]!;
  tangent[n - 1] = slope[n - 2]!;
  for (let i = 1; i < n - 1; i++) {
    const a = slope[i - 1]!;
    const b = slope[i]!;
    tangent[i] = a * b <= 0 ? 0 : (a + b) / 2;
  }
  for (let i = 0; i < n - 1; i++) {
    const m = slope[i]!;
    if (m === 0) {
      tangent[i] = 0;
      tangent[i + 1] = 0;
      continue;
    }
    const a = tangent[i]! / m;
    const b = tangent[i + 1]! / m;
    const s = a * a + b * b;
    if (s > 9) {
      const tau = 3 / Math.sqrt(s);
      tangent[i] = tau * a * m;
      tangent[i + 1] = tau * b * m;
    }
  }

  let d = `M ${r(points[0]![0])} ${r(points[0]![1])}`;
  for (let i = 0; i < n - 1; i++) {
    const [x0, y0] = points[i]!;
    const [x1, y1] = points[i + 1]!;
    const h = dx[i]! / 3;
    d += ` C ${r(x0 + h)} ${r(y0 + tangent[i]! * h)} ${r(x1 - h)} ${r(y1 - tangent[i + 1]! * h)} ${r(x1)} ${r(y1)}`;
  }
  return d;
}
