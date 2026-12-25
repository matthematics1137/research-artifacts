"""Exercise the arithmetic path of replay on isolated in-memory changes."""
import replay
import park
import spline
import seven
from copy import deepcopy
from fractions import Fraction as Q


def change(target, path):
    for key in path[:-1]:
        target = target[key]
    key = path[len(path)-1]
    if key is None:
        target.append(None)
    elif isinstance(target[key],str):
        value = Q(target[key])
        target[key] = str(Q(value.numerator+1,value.denominator))
    else:
        target[key] += 1


def main():
    clean = replay.inputs()
    checks = replay.load("claims.json")
    # The control must succeed without a hash or an existing receipt.
    replay.verify(clean,checks)
    tests = [
        ("data",("nine","E",0)),
        ("data",("sharp","E",0)),
        ("data",("sharp","v",0)),
        ("data",("sharp","Z")),
        ("data",("sharp","T",7)),
        ("claim",("sharp","cap")),
        ("claim",("new_nine","lower")),
        ("claim",("layers","t2_threshold")),
        ("claim",("layers","margins",2)),
        ("claim",("layers","two_translate_min")),
        ("data",("nine","absH")),
        ("data",("nine","Z")),
        ("data",("nine","E",7)),
        ("data",("park","old",0)),
        ("data",("park","cubic",0)),
        ("data",("park","quartic",0)),
        ("data",("park","qknots",0)),
        ("data",("gap","star","lengths",0)),
        ("claim",("ratios","cubic",2)),
        ("data",("park","grid",0)),
        ("data",("park","cubic",33)),
        ("data",("orbits","base",0,0)),
        ("data",("orbits","alternate",0,0)),
        ("data",("orbits","third",0,0)),
        ("data",("orbits","roots",6,0)),
        ("claim",("vardy","lift","triangles")),
        ("claim",("vardy","lift","cube",2)),
        ("claim",("vardy","lift","slack",4)),
        ("claim",("vardy","lift","margin")),
        ("claim",("vardy","previous")),
        ("data",("gap","raw",0,1)),
        ("data",("seven",None)),
        ("claim",("mass","cap")),
        ("claim",("vardy","excluded_rank")),
        ("claim",("vardy","lower")),
        ("claim",("vardy","upper")),
        ("claim",("vardy","historical")),
        ("claim",("vardy","boundary_sites")),
        ("claim",("vardy","last_improving_count")),
        ("claim",("gap","weighted")),
        ("claim",("gap","equal")),
        ("claim",("gap","gap")),
        ("claim",("gap","first_dimension")),
        ("claim",("arrays","small")),
        ("claim",("arrays","nine_sites")),
        ("claim",("arrays","doubled")),
        ("claim",("ratios","continuous",2)),
        ("claim",("ratios","grid",2)),
        ("claim",("ratios","historical",2)),
        ("claim",("pair","exclusion","separation")),
        ("claim",("nine","lower"))]
    for source,path in tests:
        data = deepcopy(clean) if source == "data" else clean
        expected = deepcopy(checks) if source == "claim" else checks
        change(data if source == "data" else expected, path)
        try:
            replay.verify(data,expected)
        except AssertionError:
            print("rejected",source,*path)
        else:
            raise AssertionError((source,path))
    total = len(tests)
    def reject(label,probe):
        nonlocal total
        try:
            probe()
        except AssertionError:
            print("rejected",label)
            total += 1
        else:
            raise AssertionError(label)
    for tail in (None,clean["seven"][-1]):
        reject("seven direct "+("trailing null" if tail is None else "extra row"),
               lambda: seven.exclude(clean["seven"]+[tail],6))
    for name,key in [("hull","knots"),("quartic","qknots")]:
        builder = getattr(park,name)
        for pos in range(len(builder(clean["park"][key]))):
            def broken(knots):
                p = builder(knots)
                p[pos] = p[0 if pos else 1]
                return p
            try:
                setattr(park,name,broken)
                reject("Park "+name+" substitution "+str(pos),lambda: park.arrays(clean["park"],12))
            finally:
                setattr(park,name,builder)
    assert total == 79
    for source,path in [
            ("data",("six","gram8",1,2)),
            ("data",("six","exponents",0)),
            ("data",("six","lines",0)),
            ("claim",("six","first_dimension")),
            ("claim",("six","tests")),
            ("claim",("six","saturated_rows")),
            ("claim",("six","weighted")),
            ("claim",("six","equal")),
            ("data",("extension","fourth",0,0)),
            ("data",("extension","x",0)),
            ("data",("extension","mult",1)),
            ("data",("extension","actions",0,0,0,0)),
            ("claim",("fourth","copies")),
            ("claim",("fourth","margin")),
            ("claim",("fourth","excluded_rank")),
            ("claim",("fourth","lower")),
            ("data",("tight","E",0)),
            ("data",("tight","Z")),
            ("claim",("tight","refined")),
            ("data",("align","eta",0)),
            ("data",("align","energy",0)),
            ("claim",("alignment","threshold")),
            ("claim",("alignment","middle_margin")),
            ("claim",("alignment","tiny_margins",2)),
            ("data",("spline","b",0)),
            ("data",("spline","b",207)),
            ("data",("spline","knots",7)),
            ("claim",("spline","threshold")),
            ("claim",("spline","total")),
            ("claim",("spline","lower")),
            ("claim",("headline","counts",0))]:
        data=deepcopy(clean) if source=="data" else clean
        expected=deepcopy(checks) if source=="claim" else checks
        change(data if source=="data" else expected,path)
        reject(source+" "+" ".join(map(str,path)),lambda: replay.verify(data,expected))
    original=spline.controls
    for pos in range(len(original(clean["spline"]["knots"]))):
        def substitute(knots):
            points=original(knots)
            points[pos]=points[0 if pos else 1]
            return points
        try:
            spline.controls=substitute
            reject("Park spline substitution "+str(pos),lambda: spline.prepare(clean["spline"]))
        finally:
            spline.controls=original
    assert total==134
    # Change the final loop itself in a temporary C source and compile it.
    # The changed kernel must run and return a deficient actual leaf count.
    packed,stats=spline.prepare(clean["raised"])
    def skip_endpoint(src):
        start=src.index("if (n==1) {")
        end=src.index("return checked;",start)
        loop="for (int j=start; j<s->count; ++j) {"
        fragment=src[start:end]
        assert fragment.count(loop)==1
        return src[:start]+fragment.replace(loop,loop.replace("s->count","s->count-1"))+src[end:]
    try:
        spline.verify(*packed,edit=skip_endpoint)
    except AssertionError as exc:
        assert exc.args==(("products",0,stats["total"]),)
        print("rejected Park contract.c final loop endpoint skipped")
        total+=1
    else:
        raise AssertionError("missing last control went undetected")
    for source,path in [
            ("data",("fifth","points",0,0)),
            ("data",("fifth","aux",1,0,0)),
            ("data",("fifth","clique",2,3)),
            ("data",("fifth","maps",0,1,0)),
            ("data",("fifth","coeff",115)),
            ("data",("fifth","mult",2)),
            ("claim",("fifth","triangles")),
            ("claim",("fifth","groups")),
            ("claim",("fifth","error")),
            ("claim",("fifth","slack",5)),
            ("claim",("fifth","rank")),
            ("data",("tilted","cross",1)),
            ("data",("tilted","block",2,1)),
            ("data",("tilted","phases",3)),
            ("data",("tilted","padding",1)),
            ("claim",("tilted","modes")),
            ("claim",("tilted","mixed",0,0)),
            ("claim",("tilted","cases",1,2)),
            ("data",("raised","b",0)),
            ("data",("raised","b",12)),
            ("data",("raised","b",581)),
            ("data",("raised","knots",20)),
            ("claim",("raised","diagonal")),
            ("claim",("raised","threshold")),
            ("claim",("raised","peak")),
            ("claim",("raised","total")),
            ("data",("lower","E",0)),
            ("data",("lower","absH")),
            ("claim",("lower","diagonal")),
            ("claim",("lower","refined")),
            ("data",("wide","eta",0)),
            ("data",("wide","floor",0)),
            ("data",("wide","budget",0)),
            ("data",("wide","cuts",0,0)),
            ("data",("wide","blend",0)),
            ("claim",("wide","threshold")),
            ("claim",("wide","ranks",1)),
            ("claim",("wide","regions",2,3,0)),
            ("claim",("wide","extra")),
            ("claim",("v6","vardy",0)),
            ("claim",("v6","gap",0)),
            ("claim",("v6","park",0)),
            ("claim",("v6","threshold")),
            ("claim",("v6","mass")),
            ("data",("radial","shells",0)),
            ("data",("radial","shells",8)),
            ("data",("radial","centers",2)),
            ("claim",("radial","certificates",1,1)),
            ("claim",("radial","floor_milli")),
            ("claim",("radial","lower"))]:
        data=deepcopy(clean) if source=="data" else clean
        expected=deepcopy(checks) if source=="claim" else checks
        change(data if source=="data" else expected,path)
        reject(source+" "+" ".join(map(str,path)),lambda: replay.verify(data,expected))
    assert total==185
    additions=[
        ("frame","points",1,3),("frame","extra",0,0),("frame","words",0,1),
        ("frame","maps",0,1,0),("frame","images",2,1,0),
        ("frame","stabilizers","0",0,0,0),("frame","tests",0,1,4),
        ("frame","squares",0,2,0),("frame","rows",1),
        ("twelve","den"),("twelve","block",2,1),("twelve","phases",2),
        ("twelve","cross",0),("twelve","padding",1),("twelve","poles",1),
        ("twelve","survivors",0,4),("twelve","sqrt",0),
        ("twelve","compression","relation",0),("twelve","compression","projection",1),
        *(("twelve","compression","form",i) for i in range(5)),
        ("parity","coeff",0,0),("parity","coeff",0,39),
        ("parity","coeff",1,0),("parity","coeff",1,26),("parity","end"),
        ("cell","eta",0),("cell","loss",0),("cell","floor",0),
        ("cell","mean",0),("cell","energy",0),("cell","blend",0),
        ("cell","small",0),("cell","bins"),("cell","cuts",0),
        ("cell","cuts",1),("cell","cuts",2),
        *(("cell","bills",i,j) for i in range(5) for j in (0,1))]
    claims=[
        ("frame","vertices"),("frame","edges"),("frame","triangles"),
        ("frame","cross_triangles"),("frame","groups"),("frame","anchors"),
        ("frame","constant"),("frame","cycle_error"),("frame","linear",6),
        ("frame","cost"),("frame","rank"),("frame","lower"),
        ("twelve","first_dimension"),("twelve","coordinate"),("twelve","schur"),
        ("twelve","modes"),("twelve","representatives"),("twelve","tests",3,2),
        ("twelve","mixed",0,0),("twelve","cases",1,3),("twelve","margin"),
        ("twelve","weighted"),("twelve","equal"),
        ("twelve","compression","pairs"),("twelve","compression","spectral"),
        ("twelve","compression","residual"),
        ("parity","origin"),("parity","dual"),("parity","tails"),
        ("parity","certificates",0,0),("parity","certificates",1,1),
        ("parity","shells"),("parity","floor_milli"),("parity","lower"),
        ("cell","balanced"),("cell","extra"),("cell","plain"),
        ("cell","ranks",0),("cell","ranks",1),("cell","degrees",5),
        *(("cell","envelope",i) for i in range(3)),
        *(("cell","rows",i,5) for i in range(5)),
        ("v7","vardy",0),("v7","gap",0),("v7","park",0),("v7","threshold")]
    for source,paths in (("data",additions),("claim",claims)):
        for path in paths:
            data=deepcopy(clean) if source=="data" else clean
            expected=deepcopy(checks) if source=="claim" else checks
            change(data if source=="data" else expected,path)
            reject(source+" "+" ".join(map(str,path)),lambda: replay.verify(data,expected))
    assert total==287
    extra=[
        *(("eleven","lines",i) for i in range(3)),
        ("eleven","support",3),("eleven","polynomial",1),("eleven","polynomial",2),
        *(("eleven","range",i,0) for i in range(3)),
        *(("eleven","cyclic",i) for i in range(4)),
        ("eleven","split",0),("eleven","weighted",1),("eleven","ranks",2,0),
        ("higher","end"),
        *(("higher","coeff",k,i) for k in range(2) for i in [0,1,29,51]),
        *(("distance",k,0) for k in ("eta","loss","floor","energy","mean","blend","small","radius","split")),
        ("distance","bins"),
        *(("distance","cuts",i) for i in range(3)),
        *(("distance","bills",i,k) for i in range(4) for k in range(2)),
        *(("distance",key,i) for key in ("close","far") for i in range(4))]
    outputs=[
        *(("eleven",k) for k in ("first_dimension","dimension","weighted","equal","modes")),
        ("eleven","quartic",1),("eleven","phases",3),("eleven","ranks",0,2),
        *(("eleven","classes",i) for i in range(3)), ("eleven","chamber",0),
        *(("higher",k) for k in ("degree","end","shells","tails","origin","dual","floor_milli","lower","shell_margin")),
        *(("higher","tail_min",i) for i in range(4)),
        *(("higher","certificates",i,j) for i in range(2) for j in range(2)),
        *(("distance",k) for k in ("minimum","threshold","energy","balanced","plain",
                                    "extra","bins","near","distant","spectral_slack")),
        *(("distance","ranks",i) for i in range(2)),
        *(("distance","envelope",i) for i in range(3)),
        *(("distance","rows",i,5) for i in range(4)),
        ("distance","relative",8),
        *(("distance","final_degrees",i) for i in range(5)),
        ("strings","signs",0),("strings","near"),("strings","far"),("strings","checks"),
        ("v8","vardy",1),("v8","threshold"),("v8","gap",0),("v8","dimension11",1),
        ("v8","separation",0),("v8","park",0),("v8","nine",0),("v8","chamber",0)]
    for source,paths in (("data",extra),("claim",outputs)):
        for path in paths:
            data=deepcopy(clean) if source=="data" else clean
            expected=deepcopy(checks) if source=="claim" else checks
            change(data if source=="data" else expected,path)
            reject(source+" "+" ".join(map(str,path)),lambda: replay.verify(data,expected))

    for k,value in (("uniform_sum","0"),("recurrence",["0","0"])):
        expected=deepcopy(checks)
        expected["eleven"][k]=value
        reject("eleven "+k,lambda:replay.verify(clean,expected))

    import cell,strings,audits
    for i in range(3):
        args=[Q(1),Q(2),Q(465,100)]
        args[i]+=Q(1,100)
        reject("cell branch "+str(i),lambda:cell.branch(*args))
    def contents(*files):
        return [(replay.ROOT/f).read_text() for f in files]
    def probe_set(fn,base,edits):
        fn(*base)
        for label,pos,old,new in edits:
            altered=base.copy()
            assert old in altered[pos]
            altered[pos]=altered[pos].replace(old,new,1)
            reject(label,lambda:fn(*altered))
    probe_set(audits.source,contents("contract.c","spline.py","ubsan.py"),[
        ("C point order",0,"u,v,w,x,y","u,v,x,w,y"),
        ("C row order",0,"a,b,c,d,e","b,a,c,d,e"),
        ("C negative shift guard",0,"-16385","-16384"),
        ("C small negative guard",0,"-1)>>14","-1)>>1"),
        ("C actual shift",0,"t>>14","t>>13"),
        ("Python scale",1,"1<<14","1<<13"),
        ("Python point type",1,"ct.POINTER(Point)","ct.POINTER(s)"),
        ("Python row type",1,"ct.POINTER(Row)","ct.POINTER(i)"),
        ("Python point array",1,"pack(Point,","pack(s,"),
        ("Python row array",1,"pack(Row,","pack(i,"),
        ("unused keyword",1,"edit=None","edit=None,ubsan=False"),
        ("caller keyword",2,"*packed)","*packed,ubsan=True)"),
        ("sanitizer recovery",1,"-fno-sanitize-recover","-fsanitize-recover"),
        ("dropped compiler flags",1,'"-shared",*flags','"-shared"')])
    original=spline.Point
    try:
        spline.Point=spline.Row
        reject("Python mismatched layout",spline.layout)
    finally:
        spline.Point=original
    probe_set(audits.documents,contents("paperC_v8.md","proof.md","summary.md"),[
        ("duplicated guide sentence",1,"Two dimension-eleven obstructions",
         "Two dimension-eleven obstructions. Two dimension-eleven obstructions"),
        ("wrong subsection",0,"#twelve-dimensions-and-a-seventh-degree-polynomial",
         "#two-obstructions-in-dimension-eleven"),
        ("ambiguous coupling",0,"at most two nonzero inner products","two positions"),
        ("missing slope hypothesis",0,r"since $d\le1$ and $D<2$","by inspection"),
        ("lost label",0,r"\tag{G6}",""),
        ("duplicate label",0,r"\tag{C4}",r"\tag{C3}"),
        ("extra label",0,r"\tag{P4}",r"\tag{P4}\tag{P5}"),
        ("completion marker",2,"T194_DONE","T194")])
    for before,after,code in [
        ("(l+r)%2","(l+r+1)%2",1),
        ("distance(x,t)<=1","distance(x,t)<=4",3),
        ("z<size","z<size-1",4)]:
        def alter(text):
            assert text.count(before)==1
            return text.replace(before,after)
        try:
            strings.verify(alter)
        except AssertionError as exc:
            assert exc.args==(("cell traversal",code),)
            print("rejected strings.cpp",before)
            total+=1
        else:
            raise AssertionError(before)
    print("rejected",total,"of",total)


if __name__ == "__main__":
    main()
