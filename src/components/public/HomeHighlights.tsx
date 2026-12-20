import React from 'react';
import { ArrowRight, ListChecks, BookOpen, ShieldCheck, Info, Phone } from 'lucide-react';

interface Props {
  onNavigate: (page: string) => void;
}

const TILES = [
  { page: 'how-it-works', icon: ListChecks, title: 'How It Works', text: 'Share your need, we match a nearby tutor, you attend a demo and then confirm. Four simple steps.' },
  { page: 'classes', icon: BookOpen, title: 'Classes & Subjects', text: 'Class 1 to 12 — CBSE, ICSE, JAC Board, plus JEE & NEET support across Ranchi.' },
  { page: 'safety', icon: ShieldCheck, title: 'Safety First', text: 'ID-verified tutors, private details and parents always in control of the assignment.' },
  { page: 'about', icon: Info, title: 'About Us', text: 'Who we are, why parents trust us and what they say about their experience.' },
  { page: 'contact', icon: Phone, title: 'Contact', text: 'Call or WhatsApp our coordinator for quick help in finding the right tutor.' },
];

/** Compact "explore" cards on Home: each opens its own full page. */
export const HomeHighlights: React.FC<Props> = ({ onNavigate }) => (
  <section className="relative py-12 sm:py-16">
    <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div className="text-center max-w-2xl mx-auto mb-9">
        <h2 className="text-3xl sm:text-4xl font-extrabold text-[#063B73] dark:text-white tracking-tight">Everything you need, one tap away</h2>
        <p className="text-base text-[#54708F] dark:text-slate-300 mt-2">Open any page from here or from the ☰ menu.</p>
      </div>
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-4 sm:gap-5">
        {TILES.map(({ page, icon: Icon, title, text }) => (
          <button
            key={page}
            onClick={() => onNavigate(page)}
            className="structural-card text-left p-5 rounded-3xl cursor-pointer group flex flex-col gap-3"
          >
            <span className="w-12 h-12 rounded-2xl bg-[#EAF6FF] dark:bg-slate-800 text-[#087ED1] flex items-center justify-center">
              <Icon className="w-6 h-6" />
            </span>
            <span className="font-extrabold text-lg text-[#063B73] dark:text-white">{title}</span>
            <span className="text-sm text-[#54708F] dark:text-slate-300 leading-relaxed flex-1">{text}</span>
            <span className="text-sm font-bold text-[#087ED1] inline-flex items-center gap-1">
              Open <ArrowRight className="w-4 h-4 group-hover:translate-x-1 transition-transform" />
            </span>
          </button>
        ))}
      </div>
    </div>
  </section>
);
