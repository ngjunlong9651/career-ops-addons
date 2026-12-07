import re,html,json,sys
root=sys.argv[1]
order=json.load(open(root+"/project/deck.json"))["order"]
STOP_ID="7e8a0370"  # first id of an archived section; edit per deck
if STOP_ID in order: order=order[:order.index(STOP_ID)]
def clean(x):
    x=re.sub(r'<br\s*/?>','\n',x)
    x=re.sub(r'</(p|li|h[1-6]|tr|div|th|td)>',lambda m:'\n' if m.group(1) in('p','li','h1','h2','h3','tr','div') else ' | ',x)
    x=re.sub(r'<li[^>]*>','- ',x)
    x=re.sub('<[^>]+>','',x)
    x=html.unescape(x).replace('\xa0',' ')
    x='\n'.join(re.sub(r'[ \t]+',' ',l).strip(' |') for l in x.split('\n'))
    x=re.sub(r'\n{3,}','\n\n',x)
    return x.strip()
out=[]
for i,s in enumerate(order,1):
    t=open(f"{root}/project/slides/{s}.html").read()
    a=re.search(r'<aside>(.*?)</aside>',t,re.S)
    notes=clean(a.group(1)) if a else ''
    body=t[:a.start()] if a else t
    body=re.sub(r'<svg[^>]*aria-label="([^"]*)"[^>]*>.*?</svg>',lambda m:'\n[Figure: '+m.group(1)+']\n',body,flags=re.S)
    body=re.sub(r'<svg.*?</svg>','',body,flags=re.S)
    eb=re.search(r'class="eyebrow"[^>]*>(.*?)</p>',t,re.S) or re.search(r'letter-spacing:3px; text-transform:uppercase[^>]*>(.*?)</p>',t,re.S)
    ti=re.search(r'<h[12][^>]*>(.*?)</h[12]>',t,re.S)
    out.append(dict(n=i,id=s,eyebrow=clean(eb.group(1)) if eb else '',title=clean(ti.group(1)).replace('\n',' ') if ti else '',body=clean(body),notes=notes))
json.dump(out,open(sys.argv[2],'w'),ensure_ascii=False,indent=0)
