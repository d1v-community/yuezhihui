import { type MetaFunction } from "@remix-run/node";
import { Link } from "@remix-run/react";
import { useState } from "react";
import { LanguageSwitcher } from "~/components/LanguageSwitcher";
import { useT } from "~/i18n/I18nProvider";
import { getMetaI18n } from "~/i18n/meta";
import type { MessageKey } from "~/i18n/types";

export const meta: MetaFunction = ({ matches }) => {
  const { t } = getMetaI18n(matches);
  return [{ title: [t("faq.title"), t("app.title")].join(" - ") }];
};

const faqs = [
  { id: "faq-1", question: "faq.q1.question", answer: "faq.q1.answer" },
  { id: "faq-2", question: "faq.q2.question", answer: "faq.q2.answer" },
  { id: "faq-3", question: "faq.q3.question", answer: "faq.q3.answer" },
  { id: "faq-4", question: "faq.q4.question", answer: "faq.q4.answer" },
  { id: "faq-5", question: "faq.q5.question", answer: "faq.q5.answer" },
  { id: "faq-6", question: "faq.q6.question", answer: "faq.q6.answer" },
  { id: "faq-7", question: "faq.q7.question", answer: "faq.q7.answer" },
  { id: "faq-8", question: "faq.q8.question", answer: "faq.q8.answer" },
] as const satisfies ReadonlyArray<{ id: string; question: MessageKey; answer: MessageKey }>;

export default function FaqRoute() {
  const t = useT();
  const pageTitle = t("faq.title");

  return (
    <div className="min-h-screen flex flex-col bg-white text-brand-text">
      {/* 顶部导航栏 */}
      <header className="sticky top-0 z-40 border-b border-black/5 bg-white/70 backdrop-blur">
        <div className="mx-auto max-w-7xl px-4 py-3">
          <div className="flex items-center justify-between gap-4">
            <Link to="/" className="text-sm font-semibold tracking-tight text-brand-text hover:text-black">
              {t("app.title")}
            </Link>

            <nav className="hidden md:flex items-center gap-5 text-sm text-brand-muted">
              <Link to="/wiki" className="hover:text-brand-text transition-colors">
                {t("nav.wiki")}
              </Link>
              <Link to="/faq" className="text-brand-text transition-colors">
                {t("nav.faq")}
              </Link>
              <Link to="/" className="hover:text-brand-text transition-colors">
                {t("nav.home")}
              </Link>
            </nav>

            <div className="flex items-center gap-2">
              <LanguageSwitcher />
              <Link
                to="/app"
                className="rounded-full bg-brand-text px-4 py-2 text-sm font-medium text-white hover:bg-black/90 transition"
              >
                {t("nav.openApp")}
              </Link>
            </div>
          </div>
        </div>
      </header>

      {/* 主内容区 */}
      <main className="flex-1 bg-brand-primary/20">
        <div className="mx-auto max-w-4xl px-4 py-8">
          {/* 顶部：新版结构 */}
          <div className="mb-8 text-center">
            <div className="text-xs tracking-[0.14em] uppercase text-brand-muted mb-3">FAQ</div>
            <h1 className="text-2xl font-semibold tracking-tight text-brand-text md:text-3xl">
              {pageTitle}
            </h1>
            <p className="mt-3 text-sm text-brand-muted max-w-2xl mx-auto">
              {t("faq.subtitle")}
            </p>
          </div>

          {/* 面包屑导航 */}
          <div className="mb-6 flex items-center gap-2 text-sm text-brand-muted">
            <Link to="/" className="hover:text-brand-text transition-colors">
              {t("nav.home")}
            </Link>
            <span aria-hidden="true">/</span>
            <span className="text-brand-text">{pageTitle}</span>
          </div>

          {/* 底部：问答卡片列表 */}
          <div className="space-y-3">
            {faqs.map((faq) => (
              <FaqCard key={faq.id} faq={faq} />
            ))}
          </div>
        </div>
      </main>

      {/* 页脚 */}
      <footer className="border-t border-black/5 bg-white py-8">
        <div className="mx-auto max-w-7xl px-4 text-center text-xs text-brand-muted">
          <p>{t("faq.copyright", { appTitle: t("app.title") })}</p>
        </div>
      </footer>
    </div>
  );
}

interface FaqItem {
  id: string;
  question: MessageKey;
  answer: MessageKey;
}

function FaqCard({ faq }: { faq: FaqItem }) {
  const t = useT();
  const [isOpen, setIsOpen] = useState(false);

  return (
    <div className="overflow-hidden rounded-2xl border border-black/5 bg-white/80 shadow-sm transition-all duration-200 hover:shadow-md">
      <button
        type="button"
        onClick={() => setIsOpen(!isOpen)}
        className="flex w-full items-center justify-between px-5 py-4 text-left transition-colors hover:bg-brand-primary/20"
        aria-expanded={isOpen}
      >
        <span className="text-sm font-medium text-brand-text">
          {t(faq.question)}
        </span>
        <span className={`ml-3 flex-shrink-0 text-brand-muted transition-transform duration-200 ${isOpen ? "rotate-180" : ""}`}>
          <svg
            xmlns="http://www.w3.org/2000/svg"
            width="16"
            height="16"
            viewBox="0 0 24 24"
            fill="none"
            stroke="currentColor"
            strokeWidth="2"
            strokeLinecap="round"
            strokeLinejoin="round"
          >
            <polyline points="6 9 12 15 18 9" />
          </svg>
        </span>
      </button>

      <div
        className={`grid transition-[grid-template-rows] duration-200 ease-out ${
          isOpen ? "grid-rows-[1fr]" : "grid-rows-[0fr]"
        }`}
      >
        <div className="overflow-hidden">
          <div className="border-t border-black/5 px-5 py-4 text-sm text-brand-muted leading-relaxed">
            {t(faq.answer)}
          </div>
        </div>
      </div>
    </div>
  );
}
