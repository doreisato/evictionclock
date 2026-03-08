"use client";

import { useState, useEffect } from "react";
import { createClient } from "@supabase/supabase-js";

const supabase = createClient(
  "https://jeollamxgbmlhvzdgoqt.supabase.co",
  "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Implb2xsYW14Z2JtbGh2emRnb3F0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzI3NzE5OTYsImV4cCI6MjA4ODM0Nzk5Nn0.rDUG2DPy5rB3OVJyOjzBkJAotC8OuBKbZFJFLtlxLxY"
);

const US_STATES = [
  "AL", "AK", "AZ", "AR", "CA", "CO", "CT", "DE", "FL", "GA",
  "HI", "ID", "IL", "IN", "IA", "KS", "KY", "LA", "ME", "MD",
  "MA", "MI", "MN", "MS", "MO", "MT", "NE", "NV", "NH", "NJ",
  "NM", "NY", "NC", "ND", "OH", "OK", "OR", "PA", "RI", "SC",
  "SD", "TN", "TX", "UT", "VT", "VA", "WA", "WV", "WI", "WY"
];

interface StateRule {
  state_code: string;
  notice_period_days: number;
  tenant_rights: string[];
  legal_aid_url: string;
}

export default function Home() {
  const [state, setState] = useState("");
  const [noticeDate, setNoticeDate] = useState("");
  const [stateRule, setStateRule] = useState<StateRule | null>(null);
  const [timeLeft, setTimeLeft] = useState<{ days: number; hours: number; minutes: number } | null>(null);

  useEffect(() => {
    if (state) {
      supabase
        .from("eviction_state_rules")
        .select("*")
        .eq("state_code", state)
        .single()
        .then(({ data }) => {
          if (data) setStateRule(data);
        });
    }
  }, [state]);

  useEffect(() => {
    if (noticeDate && stateRule) {
      const interval = setInterval(() => {
        const deadline = new Date(noticeDate);
        deadline.setDate(deadline.getDate() + stateRule.notice_period_days);
        const now = new Date();
        const diff = deadline.getTime() - now.getTime();
        if (diff > 0) {
          const days = Math.floor(diff / (1000 * 60 * 60 * 24));
          const hours = Math.floor((diff % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
          const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
          setTimeLeft({ days, hours, minutes });
        } else {
          setTimeLeft({ days: 0, hours: 0, minutes: 0 });
        }
      }, 1000);
      return () => clearInterval(interval);
    }
  }, [noticeDate, stateRule]);

  return (
    <main className="min-h-screen flex flex-col">
      <div className="flex-1 max-w-4xl w-full mx-auto px-6 py-12">
        <header className="mb-12">
          <h1 className="text-3xl font-semibold mb-2">EvictionClock</h1>
          <p className="text-neutral-400 leading-relaxed">
            Know your rights. Track your deadline. Get legal help.
          </p>
        </header>

        {!timeLeft ? (
          <div className="space-y-6 mb-12">
            <div>
              <label className="block text-sm font-medium text-neutral-300 mb-2">State</label>
              <select
                value={state}
                onChange={(e) => setState(e.target.value)}
                className="w-full px-4 py-3 rounded-lg bg-neutral-900 border border-neutral-800 text-white focus:outline-none focus:border-neutral-600"
              >
                <option value="">Select your state</option>
                {US_STATES.map((s) => (
                  <option key={s} value={s}>{s}</option>
                ))}
              </select>
            </div>

            <div>
              <label className="block text-sm font-medium text-neutral-300 mb-2">Eviction Notice Date</label>
              <input
                type="date"
                value={noticeDate}
                onChange={(e) => setNoticeDate(e.target.value)}
                className="w-full px-4 py-3 rounded-lg bg-neutral-900 border border-neutral-800 text-white focus:outline-none focus:border-neutral-600"
              />
            </div>
          </div>
        ) : (
          <div className="space-y-12 mb-12">
            <div className="text-center">
              <p className="text-sm text-neutral-500 uppercase tracking-widest mb-4">Time Until Court Deadline</p>
              <div className="text-[72px] font-bold tabular-nums leading-none tracking-tight">
                {timeLeft.days}d {timeLeft.hours}h {timeLeft.minutes}m
              </div>
            </div>

            {stateRule && (
              <>
                <div className="border border-neutral-800 rounded-lg p-6 bg-neutral-950">
                  <h2 className="text-xl font-semibold mb-4">Your Rights in {state}</h2>
                  <ul className="space-y-3">
                    {stateRule.tenant_rights.map((right, i) => (
                      <li key={i} className="flex items-start gap-3">
                        <span className="text-neutral-600 mt-1">•</span>
                        <span className="text-neutral-300 text-sm leading-relaxed">{right}</span>
                      </li>
                    ))}
                  </ul>
                </div>

                <div className="border border-neutral-800 rounded-lg p-6 bg-neutral-950">
                  <h2 className="text-xl font-semibold mb-4">What to Do Now</h2>
                  <ol className="space-y-3 list-decimal list-inside">
                    <li className="text-neutral-300 text-sm leading-relaxed">Document everything. Take photos of your unit and keep all written notices.</li>
                    <li className="text-neutral-300 text-sm leading-relaxed">Contact free legal aid immediately. Do not wait.</li>
                    <li className="text-neutral-300 text-sm leading-relaxed">Gather proof of payment (bank statements, receipts, money orders).</li>
                    <li className="text-neutral-300 text-sm leading-relaxed">Respond to the eviction notice in writing within the required timeframe.</li>
                    <li className="text-neutral-300 text-sm leading-relaxed">Show up to court. If you miss your court date, you automatically lose.</li>
                  </ol>
                </div>

                <div className="border border-neutral-800 rounded-lg p-6 bg-neutral-950">
                  <h2 className="text-xl font-semibold mb-3">Free Legal Help</h2>
                  <p className="text-neutral-400 text-sm mb-4">
                    You have the right to free legal representation. Contact your local legal aid organization immediately.
                  </p>
                  <a
                    href={stateRule.legal_aid_url}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="inline-block px-6 py-3 bg-white text-black font-medium rounded hover:bg-neutral-200 transition-colors text-sm"
                  >
                    Find Legal Aid in {state}
                  </a>
                </div>
              </>
            )}

            <button
              onClick={() => {
                setState("");
                setNoticeDate("");
                setStateRule(null);
                setTimeLeft(null);
              }}
              className="w-full py-3 border border-neutral-800 rounded text-sm text-neutral-400 hover:text-white hover:border-neutral-600 transition-colors"
            >
              Start Over
            </button>
          </div>
        )}
      </div>

      <footer className="border-t border-neutral-900 py-6 px-6">
        <p className="text-xs text-neutral-600 max-w-3xl mx-auto mb-4 leading-relaxed text-center">
          Educational tool. Not legal advice. Consult a lawyer. Eviction laws vary by state and jurisdiction. Always verify deadlines with your local court.
        </p>
        <p className="text-center text-xs text-neutral-600">
          Built by{" "}
          <a href="https://infinite-machines-production.up.railway.app" className="text-neutral-500 hover:text-white transition-colors">
            Infinite Machines
          </a>
        </p>
      </footer>
    </main>
  );
}