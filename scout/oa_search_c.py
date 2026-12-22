import urllib.request, urllib.parse, json, time
queries = ['lattice enumeration m-ovoids', 'Smith normal form polar graphs', 'Smith normal form symplectic quadrangle',
 'Smith normal form incidence matrices finite geometry', 'Gauss sums m-ovoids', 'cyclotomic classes ovoids symplectic',
 'elliptic quadrics m-ovoids', 'closest vector problem designs', 'lattice method 0/1 linear systems design theory',
 'W(3,13) m-ovoids enumeration', 'W(3,17) m-ovoids', 'symplectic quadrangle invariant factors',
 'm-ovoids symplectic quadrangle cyclic group', 'Gaussian heuristic lattice points coset', 'p-ranks adjacency matrices strongly regular graphs',
 'Smith normal form adjacency matrix symplectic graph', 'tight sets m-ovoids lattice', 'ovoids cyclic presentation PG(3,q)',
 'm-ovoids elliptic quadrics modular equality', 'hemisystems enumeration lattice']
for q in queries:
    url='https://api.openalex.org/works?'+urllib.parse.urlencode({'search':q,'per-page':8})
    try:
        d=json.loads(urllib.request.urlopen(url,timeout=40).read())
    except Exception as e:
        print('ERR',q,e); continue
    print('==',q,'count',d.get('meta',{}).get('count'))
    for w in d.get('results',[]):
        print('  ',w.get('publication_year'), (w.get('title') or '')[:130], '|', w.get('doi'))
    time.sleep(1.0)
