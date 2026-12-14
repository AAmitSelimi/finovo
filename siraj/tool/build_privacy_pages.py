"""Builds the public privacy-policy pages for Google Play.

Input:  store/datenschutz_de.md, store/privacy_policy_en.md (with {placeholders})
        store/privacy_info.json (controller name, address, e-mail, Supabase region, date)
Output: ../docs/siraj/datenschutz.html, ../docs/siraj/privacy.html, ../docs/siraj/index.html
        (repo-root docs/ folder, served by GitHub Pages)

Refuses to build while any field in privacy_info.json is empty, so no page with
missing controller details can be published by accident.
"""
import html, json, pathlib, re, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT = ROOT.parent / 'docs' / 'siraj'

def inline(t):
    t = html.escape(t, quote=False)
    return re.sub(r'\*\*(.+?)\*\*', r'<strong>\1</strong>', t)

def md_to_html(md):
    out, in_list = [], False
    for line in md.splitlines():
        if line.startswith('- '):
            if not in_list: out.append('<ul>'); in_list = True
            out.append(f'<li>{inline(line[2:])}</li>'); continue
        if in_list: out.append('</ul>'); in_list = False
        if not line.strip(): continue
        if line.startswith('## '): out.append(f'<h2>{inline(line[3:])}</h2>')
        elif line.startswith('# '): out.append(f'<h1>{inline(line[2:])}</h1>')
        else: out.append(f'<p>{inline(line)}</p>')
    if in_list: out.append('</ul>')
    return '\n'.join(out)

PAGE = """<!doctype html>
<html lang="{lang}"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{title}</title>
<style>
body{{margin:0;background:#f7f3ea;color:#1f2a24;font:16px/1.6 system-ui,-apple-system,Segoe UI,Roboto,sans-serif}}
main{{max-width:720px;margin:0 auto;padding:32px 16px 64px}}
h1{{color:#1d4a35;font-size:1.8em;line-height:1.2}} h2{{color:#1d4a35;font-size:1.2em;margin-top:1.8em}}
a{{color:#1d4a35}} nav{{font-size:.9em;margin-bottom:8px}}
@media (prefers-color-scheme: dark){{body{{background:#121815;color:#e6e2d8}} h1,h2,a{{color:#9fd0b4}}}}
</style></head><body><main>
<nav>{nav}</nav>
{body}
</main></body></html>
"""

def main():
    info = json.loads((ROOT / 'store/privacy_info.json').read_text())
    missing = [k for k, v in info.items() if not str(v).strip()]
    if missing:
        sys.exit('privacy_info.json: fehlende Angaben: ' + ', '.join(missing))
    OUT.mkdir(parents=True, exist_ok=True)
    pages = [('de', 'store/datenschutz_de.md', 'datenschutz.html', 'Datenschutzerklärung – SIRAJ', '<a href="privacy.html">English</a>'),
             ('en', 'store/privacy_policy_en.md', 'privacy.html', 'Privacy Policy – SIRAJ', '<a href="datenschutz.html">Deutsch</a>'),
             ('de', 'store/konto_loeschen_de.md', 'konto-loeschen.html', 'Konto löschen – SIRAJ', '<a href="delete-account.html">English</a>'),
             ('en', 'store/account_deletion_en.md', 'delete-account.html', 'Delete account – SIRAJ', '<a href="konto-loeschen.html">Deutsch</a>')]
    for lang, src, dst, title, nav in pages:
        md = (ROOT / src).read_text().format(**info)
        (OUT / dst).write_text(PAGE.format(lang=lang, title=title, nav=nav, body=md_to_html(md)))
    (OUT / 'index.html').write_text(PAGE.format(lang='de', title='SIRAJ', nav='',
        body='<h1>SIRAJ</h1><ul><li><a href="datenschutz.html">Datenschutzerklärung</a></li><li><a href="privacy.html">Privacy Policy</a></li><li><a href="konto-loeschen.html">Konto löschen</a></li><li><a href="delete-account.html">Delete account</a></li></ul>'))
    print('geschrieben:', ', '.join(str(p.relative_to(ROOT.parent)) for p in sorted(OUT.iterdir())))

if __name__ == '__main__':
    main()
