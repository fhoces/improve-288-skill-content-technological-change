# Print the storage type of each variable of old-format Stata files (header only).
import sys,struct
for f in sys.argv[1:]:
    b=open(f,'rb').read(200000); v=b[0]; e='<' if b[1]==2 else '>'
    nv=struct.unpack(e+'H',b[4:6])[0]; nl=9 if v<=108 else 33
    # header: 10 bytes + data label (81 bytes from version 108 on, 32 before) + time stamp (18)
    s=10+(81 if v>=108 else 32)+18
    t=b[s:s+nv]; n=[b[s+nv+i*nl:s+nv+(i+1)*nl].split(b'\0')[0].decode('latin1') for i in range(nv)]
    m={251:'byte',252:'int',253:'long',254:'float',255:'double',98:'byte',105:'int',108:'long',102:'float',100:'double'}
    print('##',f.split('/')[-1],'version',v); d={}
    for x,y in zip(n,t): d.setdefault(m.get(y,'str'),[]).append(x)
    for k in d: print('  ',k,':',' '.join(d[k]))
