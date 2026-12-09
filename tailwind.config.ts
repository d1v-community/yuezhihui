import type { Config } from "tailwindcss";

export default {
  darkMode: "class",
  content: ["./app/**/*.{js,jsx,ts,tsx}"],
  theme: {
    extend: {
      colors: {
        brand: {
          // From DESIGN.md (warm neutral, calm, minimal)
          primary: "#EDE6DF",
          secondary: "#C8B6A6",
          text: "#2B2B2B",
          muted: "#7A6F68",
          accent: "#8B5E5E",
          // Shared with the iOS app so web and client read as one brand.
          wine: "#8C3B4D",
          "wine-deep": "#5F2632",
          plum: "#2A1C21",
          rose: "#D59A91",
          blush: "#F1DDD5",
          paper: "#FAF6F2",
          ink: "#241C1F",
          // Landing "poster" palette: dusty mauve stage, pale stripes, golden hair, cool shadows.
          mauve: "#C2A5A6",
          "mauve-deep": "#8A6770",
          petal: "#F3E6E4",
          butter: "#F4CE6E",
          peri: "#BCC6EC",
          tan: "#C98D68",
        },
      },
      fontFamily: {
        display: [
          '"Iowan Old Style"',
          '"Palatino Linotype"',
          "Palatino",
          '"Songti SC"',
          '"Noto Serif SC"',
          '"Source Han Serif SC"',
          '"Noto Serif CJK SC"',
          "Georgia",
          "serif",
        ],
        // Poster lettering: system scripts for Latin; CJK falls through to the Song (serif) faces.
        script: [
          '"Snell Roundhand"',
          '"Segoe Script"',
          '"Songti SC"',
          '"Noto Serif SC"',
          '"Source Han Serif SC"',
          '"Noto Serif CJK SC"',
          "STSong",
          "cursive",
        ],
      },
      keyframes: {
        "lp-breathe": {
          "0%, 100%": { transform: "translateZ(0) scale(1)", opacity: "1" },
          "50%": { transform: "translateZ(0) scale(1.01)", opacity: "0.92" },
        },
        "lp-float": {
          "0%, 100%": { transform: "translate3d(0, 0, 0)" },
          "50%": { transform: "translate3d(0, -6px, 0)" },
        },
        "lp-drift": {
          "0%, 100%": { transform: "translate3d(0, 0, 0)" },
          "50%": { transform: "translate3d(0, -8px, 0)" },
        },
        "lp-spin-slow": {
          to: { transform: "rotate(360deg)" },
        },
      },
      animation: {
        "lp-breathe": "lp-breathe 3s ease-in-out infinite",
        "lp-float": "lp-float 6s ease-in-out infinite",
        "lp-drift": "lp-drift 7s ease-in-out infinite",
        "lp-spin-slow": "lp-spin-slow 80s linear infinite",
      },
    },
  },
  plugins: [],
} satisfies Config;
