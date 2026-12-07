// Let's Encrypt budget for sovereignweb.site: new certificates issued in the last 7 days, against the limit of 50 new
// certificates per registered domain per rolling 7 days (renewals of the same names are exempt; one slot refills every
// 202 minutes). Source: Cert Spotter's public API (crt.sh is the fallback; it often answers 502). Read only, no key.
// Usage: node site/factory/dinis-cruz/cl-1/certs/budget.mjs [domain] > site/factory/dinis-cruz/cl-1/certs/ledger.json
const domain = process.argv[2] || 'sovereignweb.site';
const LIMIT = 50, WINDOW = 7 * 24 * 3600e3;
const all = []; let after = '';
for (let i = 0; i < 50; i++) {
  const r = await fetch(`https://api.certspotter.com/v1/issuances?domain=${domain}&include_subdomains=true&expand=dns_names&expand=issuer${after ? `&after=${after}` : ''}`);
  if (!r.ok) { console.error(`certspotter ${r.status}`); process.exit(1); }
  const page = await r.json(); if (!page.length) break; all.push(...page); after = page.at(-1).id;
}
const now = Date.now();
const seen = new Map(); // a renewal of an identical name set is exempt: count only the first in the window
const rows = all.map((c) => ({ at: c.not_before, names: [...c.dns_names].sort(), issuer: c.issuer?.friendly_name || '' }))
  .filter((c) => /Let's Encrypt/i.test(c.issuer)).sort((a, b) => a.at.localeCompare(b.at));
const earlier = new Set(rows.filter((c) => now - Date.parse(c.at) > WINDOW).map((c) => c.names.join(',')));
const recent = rows.filter((c) => now - Date.parse(c.at) <= WINDOW).map((c) => {
  const key = c.names.join(','); const renewal = earlier.has(key) || seen.has(key); seen.set(key, 1);
  return { ...c, renewal, frees_at: new Date(Date.parse(c.at) + WINDOW).toISOString().slice(0, 16) + 'Z' };
});
const counted = recent.filter((c) => !c.renewal);
console.log(JSON.stringify({
  about: `New Let's Encrypt certificates for ${domain} in the rolling 7 days, from Cert Spotter. Limit ${LIMIT}; renewals exempt.`,
  checked: new Date(now).toISOString().slice(0, 16) + 'Z', domain, limit: LIMIT,
  used: counted.length, free: LIMIT - counted.length,
  next_frees: counted.slice(0, 5).map((c) => ({ at: c.frees_at, names: c.names })),
  issued: recent,
}, null, 2));
