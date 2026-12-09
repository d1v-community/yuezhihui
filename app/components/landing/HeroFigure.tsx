const SKIN = "#FBEDE4";
const SKIN_SHADE = "#F0D5C9";
const SKIN_LINE = "#9A6A5C";
const HAIR_LINE = "#8A5A2B";
const PORCELAIN_LINE = "#8E95B8";

/** A limb drawn as a thick rounded stroke with a thin outline around it. */
function Limb({ d, width, fill = SKIN }: { d: string; width: number; fill?: string }) {
  return (
    <>
      <path d={d} fill="none" stroke={SKIN_LINE} strokeWidth={width + 3.2} strokeLinecap="round" strokeLinejoin="round" />
      <path d={d} fill="none" stroke={fill} strokeWidth={width} strokeLinecap="round" strokeLinejoin="round" />
    </>
  );
}

/**
 * Hero illustration: she sits on the toilet, bowed over the stained underwear
 * at her knees. Every few seconds she lifts her head, glances back over her
 * shoulder and pouts — annoyed at her period, not at you — then snaps away. Soft cel shading: fair skin,
 * golden bob, cool porcelain shadows.
 */
export function HeroFigure({ className }: { className?: string }) {
  return (
    <svg viewBox="0 0 560 600" className={className} aria-hidden>
      <defs>
        <linearGradient id="hf-hair" x1="0" y1="0" x2="0" y2="1">
          <stop offset="0%" stopColor="#F9DE8A" />
          <stop offset="55%" stopColor="#F2C356" />
          <stop offset="88%" stopColor="#F3C98A" />
          <stop offset="100%" stopColor="#F6D9C4" />
        </linearGradient>
        <linearGradient id="hf-cami" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0%" stopColor="#5A5055" />
          <stop offset="100%" stopColor="#3C3539" />
        </linearGradient>
        <linearGradient id="hf-porcelain" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0%" stopColor="#FFFFFF" />
          <stop offset="60%" stopColor="#EEF1FB" />
          <stop offset="100%" stopColor="#CDD5F0" />
        </linearGradient>
        <clipPath id="hf-head-clip">
          <path d="M22 108C14 50 50 12 100 12s86 38 78 96c-2 26-8 44-18 58-20 8-100 8-120 0-10-16-16-34-18-58Z" />
        </clipPath>
        <clipPath id="hf-torso-clip">
          <path d="M190 470c-4-34 10-58 20-82 8-32 8-62 18-86 16-12 34-16 48-16l24 4c16 4 28 12 34 24-4 32-28 58-36 84-4 22 4 42 4 72-2 22-110 24-112 0Z" />
        </clipPath>
      </defs>

      {/* ── Toilet: tank behind her back, seat under her ── */}
      <g stroke={PORCELAIN_LINE} strokeWidth="1.6" strokeLinejoin="round">
        <rect x="52" y="304" width="164" height="190" rx="22" fill="url(#hf-porcelain)" />
        <rect x="42" y="286" width="184" height="30" rx="15" fill="#FFFFFF" />
        <rect x="112" y="278" width="44" height="12" rx="6" fill="#DCE1F5" />
        <path d="M118 500c6 62 52 100 132 100h60c72 0 96-48 100-100Z" fill="url(#hf-porcelain)" />
        <ellipse cx="258" cy="486" rx="156" ry="40" fill="#FFFFFF" />
        <ellipse cx="258" cy="484" rx="122" ry="24" fill="#DCE1F5" stroke="none" />
      </g>
      <path d="M70 330v130" stroke="#FFFFFF" strokeWidth="8" strokeLinecap="round" strokeOpacity="0.8" />

      {/* ── Far leg ── */}
      <Limb d="M286 446 470 404 498 600" width={38} fill={SKIN_SHADE} />

      {/* ── Underwear stretched between the shins, stain facing up ── */}
      <g strokeLinejoin="round">
        <path
          d="M414 486c18-2 44-10 66-20l10 26c-6 26-22 44-42 46-16 2-28-8-34-22Z"
          fill="#F4F6FD"
          stroke={PORCELAIN_LINE}
          strokeWidth="1.5"
        />
        <path d="M424 506c16 4 40-2 58-16" fill="none" stroke="#C9D1EE" strokeWidth="1.4" strokeLinecap="round" />
        <g transform="rotate(-18 452 504)">
          <ellipse cx="452" cy="504" rx="15" ry="9" fill="#C2424F" fillOpacity="0.35" className="hf-stain-halo" />
          <ellipse cx="452" cy="504" rx="14" ry="8.5" fill="#B23A48" />
          <ellipse cx="455" cy="505" rx="7.5" ry="4.5" fill="#8C2233" />
          <ellipse cx="446" cy="501" rx="3" ry="1.6" fill="#D9707A" fillOpacity="0.8" />
        </g>
      </g>

      {/* ── Near leg, then the waistband wrapping both shins ── */}
      <Limb d="M258 462 398 444 410 600" width={42} />
      <path d="M300 440c30-6 62-8 90-6" fill="none" stroke="#FFFFFF" strokeOpacity="0.7" strokeWidth="5" strokeLinecap="round" />
      <g stroke={PORCELAIN_LINE} strokeWidth="1.5" strokeLinejoin="round">
        <path d="M378 484c16 4 36 4 52-2l2 24c-16 8-38 8-54 2Z" fill="#FFFFFF" />
        <path d="M466 468c12 2 28 0 40-6l4 22c-12 8-28 10-42 8Z" fill="#EEF1FB" />
      </g>

      {/* ── Upper body: breathes gently ── */}
      <g className="hf-twist">
        <g className="hf-breathe">
        {/* Torso: bare shoulders, charcoal camisole */}
        <path
          d="M190 470c-4-34 10-58 20-82 8-32 8-62 18-86 16-12 34-16 48-16l24 4c16 4 28 12 34 24-4 32-28 58-36 84-4 22 4 42 4 72-2 22-110 24-112 0Z"
          fill={SKIN}
          stroke={SKIN_LINE}
          strokeWidth="1.6"
          strokeLinejoin="round"
        />
        <g clipPath="url(#hf-torso-clip)">
          <path d="M300 290c16 4 28 12 34 24-4 32-28 58-36 84l-18-40Z" fill="#B9A0D8" fillOpacity="0.22" />
          <ellipse cx="250" cy="314" rx="18" ry="9" fill="#FFFFFF" fillOpacity="0.45" />
          <path
            d="M180 500c-2-60 18-86 30-112 4-14 6-28 8-42 32 14 72 14 104 2-8 20-20 34-24 50-4 22 6 44 6 102Z"
            fill="url(#hf-cami)"
            stroke="#2F292C"
            strokeWidth="1.4"
          />
          <path d="M224 366c26 10 56 10 82 2" fill="none" stroke="#7A6E74" strokeOpacity="0.55" strokeWidth="1.2" strokeLinecap="round" />
        </g>
        <path d="M226 348c2-18 8-34 18-48M316 350c2-16 0-30-6-46" fill="none" stroke="#3C3539" strokeWidth="4" strokeLinecap="round" />

        {/* Near arm reaching to the waistband */}
        <Limb d="M237 320C232 354 238 386 254 406 292 426 342 454 384 478" width={21} />

        {/* Neck */}
        <Limb d="M285 298 300 270" width={30} />

        {/*
          One head, turned in place. The bob's silhouette and its highlight stay put;
          inside it the back-of-head strands slide off one side while the face slides
          in from the other, squeezed at the edge like a surface coming round a sphere.
        */}
        <g transform="translate(314 212) scale(0.94) translate(-100 -100)">
          <g className="hf-head">
            <path d="M148 148c18 2 26 20 14 32-8 8-26 6-32-6Z" fill={SKIN} stroke={SKIN_LINE} strokeWidth="1.8" strokeLinejoin="round" className="hf-jaw" />
            <path d="M22 108C14 50 50 12 100 12s86 38 78 96c-2 26-8 44-18 58-20 8-100 8-120 0-10-16-16-34-18-58Z" fill="url(#hf-hair)" stroke={HAIR_LINE} strokeWidth="1.9" strokeLinejoin="round" />

            <g clipPath="url(#hf-head-clip)">
              {/* Back of the head */}
              <g className="hf-back">
                {[46, 66, 86, 112, 132, 152].map((x) => {
                  const dx = x - 100;
                  return (
                    <path
                      key={x}
                      d={`M100 24C${Math.round(100 + dx * 1.15)} 54 ${Math.round(x + dx * 0.28)} 112 ${x} 166`}
                      fill="none"
                      stroke="#C4862A"
                      strokeOpacity="0.4"
                      strokeWidth="1.2"
                      strokeLinecap="round"
                    />
                  );
                })}
                <path d="M158 78c10 24 10 54 0 82" fill="none" stroke="#B9A0D8" strokeOpacity="0.32" strokeWidth="12" strokeLinecap="round" />
              </g>

              {/* Face */}
              <g className="hf-face">
                <path
                  d="M38 90c-10 22-14 44 2 60 14 12 38 16 56 8 18-8 30-24 30-66Z"
                  fill={SKIN}
                  stroke={SKIN_LINE}
                  strokeWidth="1.7"
                  strokeLinejoin="round"
                />
                <g className="hf-blush" fill="#F4A6A0">
                  <ellipse cx="46" cy="134" rx="11" ry="6.5" />
                  <ellipse cx="106" cy="134" rx="11" ry="6.5" />
                </g>
                {/* Half-lidded, sideways glare; blinks once on arrival */}
                <g className="hf-eyes">
                  <path d="M49 112a8 10 0 0 0 15-1Z" fill="#8A5540" />
                  <path d="M88 112a10 11 0 0 0 20 0Z" fill="#8A5540" />
                  <circle cx="53" cy="114" r="1.8" fill="#FFFFFF" />
                  <circle cx="93" cy="115" r="2.2" fill="#FFFFFF" />
                  <path d="M45 112q10-6 21-1M84 111q14-7 28 1" fill="none" stroke="#4A2E2A" strokeWidth="3" strokeLinecap="round" />
                </g>
                <path d="M66 147q5-6 11 0" fill="none" stroke="#A8554E" strokeWidth="2.4" strokeLinecap="round" className="hf-mouth" />
                <path d="M70 131l2 3" fill="none" stroke={SKIN_LINE} strokeWidth="1.6" strokeLinecap="round" />
                {/* Fringe */}
                <path
                  d="M24 104C20 54 56 16 100 14c46 0 82 40 76 90-16-4-26-12-36-26-2 14-8 22-18 26-6-12-14-20-22-24-4 12-14 20-28 24-2-10-6-18-12-22-6 12-16 20-26 24Z"
                  fill="url(#hf-hair)"
                  stroke={HAIR_LINE}
                  strokeWidth="1.9"
                  strokeLinejoin="round"
                />
                {/* Brows show through the fringe and drop into a scowl */}
                <path d="M44 97l21 6M85 103l25-8" fill="none" stroke="#9A6A2A" strokeWidth="2.6" strokeLinecap="round" className="hf-brows" />
              </g>
            </g>

            {/* The highlight belongs to the light, not the head — it never moves. */}
            <path d="M44 62c18-22 86-26 112 2" fill="none" stroke="#FFF5CC" strokeOpacity="0.8" strokeWidth="10" strokeLinecap="round" />
            <path d="M54 82c20-16 72-18 94-2" fill="none" stroke="#FFF5CC" strokeOpacity="0.5" strokeWidth="3.5" strokeLinecap="round" />

            {/* Sulk marks */}
            <g className="hf-anger" fill="none" stroke="#C2424F" strokeWidth="3.4" strokeLinecap="round">
              <path d="M150 22q7 3 6 10M168 22q-7 3-6 10M150 46q7-3 6-10M168 46q-7-3-6-10" />
            </g>
            <g className="hf-puff">
              <path d="M10 150a8 8 0 1 1 6 13h-14a6 6 0 0 1 2-11 7 7 0 0 1 6-2Z" fill="#FFFFFF" fillOpacity="0.9" stroke={PORCELAIN_LINE} strokeWidth="1.2" />
            </g>
          </g>
        </g>
        </g>
      </g>
    </svg>
  );
}
