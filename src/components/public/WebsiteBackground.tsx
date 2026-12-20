import React from 'react';

const puff = (x: string, y: string, w: number, h: number, a: number) => ({
  left: x, top: y, width: w, height: h,
  background: `radial-gradient(ellipse at center, rgba(255,255,255,${a}) 0%, rgba(255,255,255,${a * 0.55}) 45%, rgba(255,255,255,0) 72%)`,
});

const PUFFS: Array<[string, string, number, number, number]> = [
  ['-8%', '1%', 620, 260, 0.95], ['62%', '4%', 560, 240, 0.9], ['20%', '14%', 700, 280, 0.7],
  ['70%', '26%', 640, 260, 0.9], ['-10%', '34%', 640, 280, 0.9], ['38%', '46%', 720, 300, 0.75],
  ['64%', '60%', 640, 280, 0.9], ['-8%', '68%', 640, 280, 0.9], ['34%', '82%', 760, 300, 0.85],
];

/** Soft sky with drifting cloud puffs. Plain gradients only: no blur filter, no images. */
export const WebsiteBackground: React.FC = () => (
  <div aria-hidden="true" className="absolute inset-0 pointer-events-none -z-10 overflow-hidden select-none">
    <div className="dark:opacity-10">
      {PUFFS.map(([x, y, w, h, a], i) => (
        <div key={i} className={`absolute ${i % 2 ? 'hidden sm:block' : ''} cloud-drift`} style={puff(x, y, w, h, a)} />
      ))}
    </div>
  </div>
);
