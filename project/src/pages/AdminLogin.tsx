import { useState } from 'react';
import { Fingerprint, KeyRound, LogIn, LockKeyhole, Settings2, ShieldCheck, Sparkles } from 'lucide-react';
import { api } from '../lib/types';

export default function AdminLogin({ onLogin }: { onLogin: () => void }) {
  const [username, setUsername] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setBusy(true);
    setError(null);
    try {
      await api('/index.php?endpoint=login', {
        method: 'POST',
        body: JSON.stringify({ username, password }),
      });
      sessionStorage.setItem('evoting_admin', '1');
      onLogin();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Login gagal.');
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="voter-login-page min-h-screen">
      <main className="relative mx-auto grid min-h-screen max-w-6xl items-center gap-7 px-4 py-6 sm:px-6 sm:py-10 lg:grid-cols-[1.05fr_0.95fr] lg:gap-14 lg:py-12">
        <section className="voter-login-hero">
          <div className="relative z-10">
            <div className="inline-flex items-center gap-2 rounded-full border border-white/20 bg-white/10 px-3.5 py-2 text-xs font-semibold tracking-wide text-white backdrop-blur">
              <Sparkles size={14} /> PANEL ADMIN OSIS
            </div>
            <h1 className="mt-6 max-w-xl text-4xl font-extrabold leading-tight tracking-tight text-white sm:text-5xl">
              Kelola pemilihan <span className="voter-login-highlight">dengan aman dan mudah.</span>
            </h1>
            <p className="mt-4 max-w-lg text-sm leading-6 text-blue-50 sm:text-base sm:leading-7">
              Atur pasangan calon, data pemilih, publikasi hasil, dan pantau jalannya pemilihan dalam satu panel.
            </p>

            <div className="mt-7 grid gap-3 sm:grid-cols-2">
              <div className="rounded-2xl border border-white/15 bg-white/10 p-4 backdrop-blur">
                <ShieldCheck size={19} className="text-emerald-200" />
                <p className="mt-3 text-sm font-bold text-white">Akses khusus panitia</p>
                <p className="mt-1 text-xs leading-relaxed text-blue-100">Gunakan akun admin yang telah diberikan oleh pengelola sistem.</p>
              </div>
              <div className="rounded-2xl border border-white/15 bg-white/10 p-4 backdrop-blur">
                <Fingerprint size={19} className="text-cyan-200" />
                <p className="mt-3 text-sm font-bold text-white">Kontrol terpusat</p>
                <p className="mt-1 text-xs leading-relaxed text-blue-100">Kelola kandidat, pemilih, dan status pemungutan suara.</p>
              </div>
            </div>

            <div className="voter-preview-card mt-7 max-w-md">
              <div className="flex items-center justify-between gap-3">
                <div>
                  <p className="text-[10px] font-bold uppercase tracking-[0.16em] text-blue-100">Panel pengelolaan</p>
                  <p className="mt-1 text-sm font-bold text-white">Atur. Pantau. Umumkan.</p>
                </div>
                <span className="flex h-10 w-10 items-center justify-center rounded-xl bg-white/15 text-white"><Settings2 size={20} /></span>
              </div>
              <div className="mt-4 flex items-center gap-2">
                {['Kandidat', 'Pemilih', 'Hasil'].map((step, index) => (
                  <div key={step} className="flex min-w-0 flex-1 items-center gap-2">
                    <span className="flex h-6 w-6 shrink-0 items-center justify-center rounded-full bg-white text-[11px] font-bold text-blue-700">{index + 1}</span>
                    <span className="truncate text-[11px] font-medium text-blue-50">{step}</span>
                  </div>
                ))}
              </div>
            </div>
          </div>
        </section>

        <section className="panel-card w-full p-5 shadow-xl shadow-slate-200/60 sm:p-8">
          <div className="mb-6">
            <div className="mb-4 flex h-12 w-12 items-center justify-center rounded-2xl bg-blue-50 text-blue-700">
              <LockKeyhole size={23} />
            </div>
            <h2 className="text-2xl font-bold tracking-tight text-slate-900">Masuk Admin</h2>
            <p className="mt-1 text-sm leading-relaxed text-slate-500">Masuk untuk membuka panel pengelolaan pemilihan OSIS.</p>
          </div>

          <form onSubmit={submit} className="space-y-4">
            <label className="block">
              <span className="mb-2 block text-sm font-semibold text-slate-700">Username Admin</span>
              <input
                type="text"
                value={username}
                onChange={(e) => setUsername(e.target.value)}
                placeholder="Masukkan username"
                autoComplete="username"
                autoFocus
                required
                className="w-full rounded-xl border border-slate-200 bg-white px-3.5 py-3 text-slate-900 placeholder-slate-400 outline-none transition focus:border-blue-500 focus:ring-4 focus:ring-blue-500/10"
              />
            </label>
            <label className="block">
              <span className="mb-2 flex items-center gap-1.5 text-sm font-semibold text-slate-700">
                <KeyRound size={15} /> Password
              </span>
              <input
                type="password"
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                placeholder="Masukkan password"
                autoComplete="current-password"
                required
                className="w-full rounded-xl border border-slate-200 bg-white px-3.5 py-3 text-slate-900 placeholder-slate-400 outline-none transition focus:border-blue-500 focus:ring-4 focus:ring-blue-500/10"
              />
            </label>

            {error && (
              <p role="alert" className="rounded-xl border border-red-200 bg-red-50 px-3.5 py-3 text-sm text-red-700">{error}</p>
            )}

            <button
              type="submit"
              disabled={busy}
              className="action-primary flex w-full items-center justify-center gap-2 rounded-xl py-3.5 font-bold text-white disabled:cursor-wait disabled:opacity-60"
            >
              <LogIn size={18} />
              {busy ? 'Memeriksa...' : 'Masuk Panel Admin'}
            </button>
          </form>

          <div className="mt-5 flex items-start gap-3 rounded-xl bg-blue-50 p-3.5">
            <ShieldCheck size={17} className="mt-0.5 shrink-0 text-blue-700" />
            <p className="text-xs leading-relaxed text-blue-900">Jaga kerahasiaan akun admin dan jangan membagikan kata sandi kepada pemilih.</p>
          </div>
        </section>
      </main>
    </div>
  );
}
