import urllib.request, urllib.parse, xml.etree.ElementTree as ET, time
queries = [
 'all:"m-ovoids"',
 'all:"m-ovoids" AND all:"lattice"',
 'all:"ovoid" AND all:"lattice enumeration"',
 'all:"ovoids" AND all:"closest vector"',
 'all:"designs" AND all:"lattice enumeration"',
 'all:"market split" AND all:"lattice"',
 'all:"Smith normal form" AND all:"polar graphs"',
 'all:"Smith normal form" AND all:"symplectic"',
 'all:"Smith normal form" AND all:"incidence matrix"',
 'all:"critical group" AND all:"polar graph"',
 'all:"invariant factors" AND all:"generalized quadrangle"',
 'all:"Gauss sum" AND all:"ovoid"',
 'all:"Gauss sums" AND all:"quadrangle"',
 'all:"cyclotomic classes" AND all:"ovoid"',
 'all:"cyclic presentation" AND all:"ovoid"',
 'all:"elliptic quadric" AND all:"m-ovoid"',
 'all:"elliptic quadrics" AND all:"m-ovoid"',
 'all:"m-ovoids" AND all:"W(3,13)"',
 'all:"m-ovoids" AND all:"W(3,17)"',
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
    url='https://export.arxiv.org/api/query?'+urllib.parse.urlencode({'search_query':q,'max_results':50})
    try:
        d=urllib.request.urlopen(url, timeout=40).read()
    except Exception as e:
        print('ERR',q,e); continue
    root=ET.fromstring(d)
    ents=root.findall('a:entry',ns)
    print('==',q,'->',len(ents))
    for e in ents:
        t=' '.join(e.find('a:title',ns).text.split())
        i=e.find('a:id',ns).text.rsplit('/',1)[-1]
        y=e.find('a:published',ns).text[:4]
        print('  ',i,y,t[:140])
    time.sleep(2.0)
