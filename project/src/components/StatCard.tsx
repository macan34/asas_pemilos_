import type { ReactNode } from 'react';

interface StatCardProps {
  title: string;
  value: number;
  suffix: string;
  icon: ReactNode;
  accent: string;
}

export default function StatCard({ title, value, suffix, icon, accent }: StatCardProps) {
  return (
    <article className="panel-card flex items-center gap-4 p-4 sm:p-5">
      <div aria-hidden="true" className={`flex h-12 w-12 shrink-0 items-center justify-center rounded-xl text-white ${accent}`}>
        {icon}
      </div>
      <div className="min-w-0">
        <p className="truncate text-sm font-medium text-slate-500">{title}</p>
        <p className="mt-1 text-2xl font-bold tracking-tight text-slate-900">
          {new Intl.NumberFormat('id-ID').format(value)}
          <span className="ml-1.5 text-xs font-medium text-slate-500">{suffix}</span>
        </p>
      </div>
    </article>
  );
}
