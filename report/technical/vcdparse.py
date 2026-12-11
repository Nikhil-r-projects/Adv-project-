import sys, pickle
def parse(path, ids):
    tr = {i: [] for i in ids}; t = 0
    with open(path) as f:
        for line in f:
            if line.startswith('$enddefinitions'): break
        for line in f:
            c = line[0]
            if c == '#': t = int(line[1:]); continue
            if c == 'b':
                v, i = line[1:].split()
                if i in tr: tr[i].append((t, v))
            elif c in '01xz':
                i = line[1:].strip()
                if i in tr: tr[i].append((t, c))
    return tr
if __name__ == '__main__':
    ids = list('*1$#') + ['@','G','C','B','?',';','=','<','I','A','K','J','0','+']
    tr = parse(sys.argv[1], ids)
    pickle.dump(tr, open(sys.argv[2], 'wb'))
    print([ (t,v) for t,v in tr['1'] ][:40])
