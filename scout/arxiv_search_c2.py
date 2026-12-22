import urllib.request, urllib.parse, xml.etree.ElementTree as ET, time
queries = [
 'all:"hemisystems" AND all:"lattice"',
 'all:"ovoids" AND all:"Gauss sums"',
 'all:"tight sets" AND all:"lattice"',
 'all:"p-rank" AND all:"symplectic"',
 'all:"modular equality" AND all:"m-ovoids"',
 'all:"elliptic quadrics" AND all:"formalization"',
 'all:"m-ovoid" AND all:"enumeration"',
 'all:"m-ovoid" AND all:"cyclotomic"',
 'all:"ovoid" AND all:"cyclic group" AND all:"PG(3,"',
 'all:"ovoids" AND all:"W(3,q)"',
]
ns={'a':'http://www.w3.org/2005/Atom'}
for q in queries:
    for attempt in range(4):
        url='https://export.arxiv.org/api/query?'+urllib.parse.urlencode({'search_query':q,'max_results':50})
        try:
            d=urllib.request.urlopen(url, timeout=40).read()
            break
        except Exception as e:
            print('ERR',q,e); time.sleep(15); d=None
    if d is None: continue
    root=ET.fromstring(d)
    ents=root.findall('a:entry',ns)
    print('==',q,'->',len(ents))
    for e in ents:
        t=' '.join(e.find('a:title',ns).text.split())
        i=e.find('a:id',ns).text.rsplit('/',1)[-1]
        y=e.find('a:published',ns).text[:4]
        print('  ',i,y,t[:140])
    time.sleep(6.0)
