"""Run the full calculation sequentially. Report only checked results."""
import os
import sys
from pathlib import Path
import json
from hashlib import sha256

if not __debug__:
    raise RuntimeError("Enable Python assertions")
sys.dont_write_bytecode = True
for name in ("OMP_NUM_THREADS","OPENBLAS_NUM_THREADS","MKL_NUM_THREADS",
             "NUMEXPR_NUM_THREADS","BLIS_NUM_THREADS","VECLIB_MAXIMUM_THREADS"):
    os.environ[name] = "1"

import six
import align
import spline
import layers
import gap
import nine
import pair
import park
import upper
import vardy
import wide
import tilted
import radial
import parity
import twelve
import cell
import eleven
import distance
import audits
import strings
from functools import lru_cache
from fractions import Fraction as Q

ROOT = Path(__file__).resolve().parent


def unique(pairs):
    obj = dict(pairs)
    assert len(obj) == len(pairs)
    return obj


def integer_tree(obj):
    if type(obj) is list:
        return all(integer_tree(v) for v in obj)
    if type(obj) is dict:
        return all(integer_tree(v) for v in obj.values())
    return type(obj) is int


def load(filename):
    return json.loads((ROOT/filename).read_text(encoding="utf-8"),object_pairs_hook=unique)


def inputs():
    return {key:load(key+".json") for key in ("nine","sharp","park","gap","seven","orbits","extension","spline","align","tight","six","fifth","wide","lower","tilted","raised","radial","parity","frame","twelve","cell","eleven","higher","distance")}


@lru_cache(maxsize=32)
def calculate(function,serialized):
    # Reuse only deterministic subproofs with the same complete input.
    # The clean control and every changed input require a fresh computation.
    return function(*json.loads(serialized))


def memo(function,*args):
    return calculate(function,json.dumps(args,separators=(",",":")))


def verify(data, expected):
    assert integer_tree(data)
    report = {}
    def record(key, result):
        assert json.dumps(result,sort_keys=True) == json.dumps(expected[key],sort_keys=True), key
        report[key] = result
    raw, z, f, cap = nine.polynomial(data["nine"])
    record("mass",dict(raw=list(map(int,raw)),coefficients=list(map(str,f)),cap=str(cap)))
    raw2,z2,f2,cap2 = nine.polynomial(data["sharp"])
    assert cap2 < cap
    record("sharp",dict(raw=list(map(int,raw2)),coefficients=list(map(str,f2)),cap=str(cap2)))
    r3,z3,f3,c3=nine.polynomial(data["tight"])
    assert c3<cap2 and (z3==z2).all() and (r3[1:]==raw2[1:]).all()
    assert r3[0]+10000000==raw2[0] and data["tight"]["Z"]==data["sharp"]["Z"]
    diagonal=nine.tensor(f3[None,:],0,()).item()
    refined=r3[0]/(-2*r3[30]+diagonal)
    assert 0<refined<c3 and 43*refined<1<=44*refined
    record("tight",dict(raw=list(map(int,r3)),coefficients=list(map(str,f3)),
           cap=str(c3),diagonal=str(diagonal),refined=str(refined)))
    sizes = memo(upper.prove)
    record("arrays",sizes)
    record("layers",memo(layers.verify,sizes["nine_sites"]))
    record("alignment",memo(align.check,data["align"],sizes["nine_sites"]))
    packed,spline_report=memo(spline.prepare,data["spline"])
    record("spline",spline_report)
    controls, stats = memo(park.arrays,data["park"],sizes["dimension"])
    record("ratios",stats)
    assert max(values[2] for values in stats.values()) <= sizes["doubled"]
    v=memo(vardy.prove,data["orbits"],data["extension"],data["fifth"]).copy()
    fifth=v.pop("fifth")
    fourth=v.pop("fourth")
    record("vardy",v)
    record("fourth",fourth)
    counts=list(range(fourth["lower"],v["last_improving_count"]+1))
    assert stats["continuous"][2]<spline_report["lower"]<=sizes["doubled"]
    record("gap",memo(gap.prove,data["seven"],data["gap"]))
    record("six",memo(six.prove,data["six"],data["gap"],report["gap"]))
    g=report["six"]
    assert g["first_dimension"]<report["gap"]["first_dimension"]
    assert [g[k] for k in ("weighted","equal","gap")]==[report["gap"][k] for k in ("weighted","equal","gap")]
    record("headline",dict(vardy=[fourth["lower"],v["upper"]],counts=counts,
           gap=[g["first_dimension"],g["weighted"],g["equal"]],
           park=[spline_report["lower"],sizes["doubled"]],
           nine=[44,sizes["nine_sites"]],mass=str(refined),
           threshold=report["alignment"]["threshold"]))
    record("fifth",fifth)
    assert fourth["lower"] < fifth["lower"] <= v["upper"]
    assert fifth["lower"]>v["last_improving_count"]
    record("tilted",memo(tilted.verify,data["tilted"],report["gap"],data["gap"]))
    t=report["tilted"]
    assert t["first_dimension"]==13<g["first_dimension"]
    assert (t["weighted"],t["equal"],t["gap"])==(8,10,2)
    record("wide",memo(wide.verify,data["wide"],sizes["nine_sites"]))
    assert Q(report["wide"]["threshold"])<=Q(99,100)<Q(report["alignment"]["threshold"])
    r4,z4,f4,c4=nine.polynomial(data["lower"])
    assert (z4==z3).all() and (r4[1:]==r3[1:]).all()
    assert r4[0]+2000000==r3[0] and data["lower"]["Z"]==data["tight"]["Z"]
    diag4=nine.tensor(f4[None,:],0,()).item()
    ref4=r4[0]/(-2*r4[30]+diag4)
    assert 0<ref4<c4<refined<c3 and 43*ref4<1<=44*ref4
    record("lower",dict(raw=list(map(int,r4)),coefficients=list(map(str,f4)),
           cap=str(c4),diagonal=str(diag4),refined=str(ref4)))
    pack4,s4=memo(spline.prepare,data["raised"])
    assert data["raised"]["b"][13:]==data["spline"]["b"][13:]
    assert spline_report["lower"]<s4["lower"]<=sizes["doubled"]
    record("raised",s4)
    record("radial",memo(radial.prove,data["radial"]))
    assert s4["lower"]<report["radial"]["lower"]<=sizes["doubled"]
    record("v6",dict(vardy=[fifth["lower"],v["upper"]],
           counts=list(range(fifth["lower"],v["last_improving_count"]+1)),
           gap=[t["first_dimension"],t["weighted"],t["equal"]],
           park=[report["radial"]["lower"],sizes["doubled"]],
           nine=[44,sizes["nine_sites"]],mass=str(ref4),threshold=report["wide"]["threshold"]))
    record("twelve",memo(twelve.verify,data["twelve"],report["gap"],data["gap"]))
    record("cell",memo(cell.verify,data["cell"],sizes["nine_sites"]))
    record("parity",memo(parity.verify,data["parity"]))
    proof=memo(vardy.prove,data["orbits"],data["extension"],data["fifth"],data["frame"])
    record("frame",proof["frame"])
    f7,d7,p7,c7=[report[key] for key in ("frame","twelve","parity","cell")]
    assert f7["lower"]==v["upper"]==64
    assert d7["first_dimension"]==12 and (d7["weighted"],d7["equal"])==(8,10)
    assert report["radial"]["lower"]<p7["lower"]<=sizes["doubled"]
    assert Q(c7["threshold"])<Q(report["wide"]["threshold"])
    record("v7",dict(vardy=[f7["lower"],v["upper"]],counts=[],
           gap=[d7["first_dimension"],d7["weighted"],d7["equal"]],
           park=[p7["lower"],sizes["doubled"]],nine=report["v6"]["nine"],
           mass=str(ref4),threshold=c7["threshold"]))
    record("eleven",memo(eleven.verify,data["eleven"],d7,data["gap"]))
    record("higher",memo(parity.verify,data["higher"],True))
    record("distance",memo(distance.verify,data["distance"],sizes["nine_sites"]))
    record("strings",memo(strings.verify))
    g8,p8,c8=[report[x] for x in ("eleven","higher","distance")]
    assert (g8["first_dimension"],g8["dimension"],g8["weighted"],g8["equal"])==(9,11,4,5)
    assert p7["lower"]<p8["lower"]<=sizes["doubled"]
    assert Q(c8["threshold"])<Q(c7["threshold"]) and c8["minimum"]==48
    record("v8",dict(report["v7"],park=[p8["lower"],sizes["doubled"]],
           threshold=c8["threshold"],dimension11=[g8["weighted"],g8["equal"]],
           separation=[g8["first_dimension"],g8["weighted"],g8["equal"]],
           chamber=g8["chamber"]))
    record("pair",pair.prove(z,f,cap))
    record("new_pair",pair.prove(z2,f2,cap2))
    assert (expected["nine"]["lower"] - 1)*cap < 1 <= expected["nine"]["lower"]*cap
    assert (expected["new_nine"]["lower"] - 1)*cap2 < 1 <= expected["new_nine"]["lower"]*cap2
    certificate = nine.prove(f,cap)
    assert certificate.pop("coefficients") == report["mass"]["coefficients"]
    assert certificate["lower"] <= sizes["nine_sites"]
    record("nine",certificate)
    sharp = nine.prove(f2,cap2)
    assert sharp.pop("coefficients") == report["sharp"]["coefficients"]
    assert sharp["lower"] <= sizes["nine_sites"]
    record("new_nine",sharp)
    tight=nine.prove(f3,c3)
    assert tight.pop("coefficients")==report["tight"]["coefficients"]
    assert tight["lower"]==report["headline"]["nine"][0]
    record("tight_nine",tight)
    new=nine.prove(f4,c4)
    assert new.pop("coefficients")==report["lower"]["coefficients"]
    assert new["lower"]==report["v6"]["nine"][0]
    record("lower_nine",new)
    record("multisets",{key:park.verify(*entry) for key,entry in controls.items()})
    record("spline_products",spline.verify(*packed))
    record("raised_products",spline.verify(*pack4))
    assert report == expected
    return report


def receipt(report):
    v = report["vardy"]
    g = report["gap"]
    p = report["pair"]
    h = p["exclusion"]
    n = report["nine"]
    better = report["new_nine"]
    layer = report["layers"]
    lift = v["lift"]
    a = report["arrays"]
    fourth=report["fourth"]
    pack=report["spline"]
    aligned=report["alignment"]
    best=report["tight_nine"]
    short=report["six"]
    fifth=report["fifth"]
    t=report["tilted"]
    w=report["wide"]
    l=report["lower_nine"]
    u=report["raised"]
    h6=report["v6"]
    radial_result=report["radial"]
    fr,d7,p7,c7,h7=[report[key] for key in ("frame","twelve","parity","cell","v7")]
    g8,p8,c8,h8=[report[key] for key in ("eleven","higher","distance","v8")]
    lines = ['T157 checks',
        f'Vardy classes {v["classes"]}, boundary sites {v["boundary_sites"]}, survivors {v["survivors"]}',
        f'Vardy words {v["words"]}, rows {v["rows"]}, cross {v["cross"]}, internal {v["internal"]}',
        f'Vardy previous trace {v["intercept"]}, slopes {v["slopes"]}, squared losses {v["loss"]}',
        f'Vardy base {v["base"]}, extra {v["extras"]}, active {v["active"]}, previous exclusion {v["previous_rank"]}',
        f'Vardy third set {lift["size"]}, rows {lift["rows"]}, cross {lift["cross"]}',
        f'Vardy quadratic {lift["square"]}, triangles {lift["triangles"]}, cubic {lift["cube"]}',
        f'Vardy blend {lift["blend"]}, weights {lift["weights"]}, slack {lift["slack"]}',
        f'Vardy residual rank >= {lift["required_rank"]}, excluded {v["excluded_rank"]}, margin {lift["margin"]}',
        f'Vardy R^2 > {v["boundary"]} lower {v["historical"]} -> {v["previous"]} -> {v["lower"]}, upper at {v["top"]} is {v["upper"]}',
        f'Vardy score comparison {v["comparison"]}, last possible improving count {v["last_improving_count"]}',
        f'Blocks {[row[:4] for row in g["block_checks"]]}, Newton cases {g["cases"]}',
        f'Special block {g["star"][:3]}, counts {g["star"][3]}',
        f'Exclusions at {g["excluded_rows"]} sites, marginal {g["marginal"]}, coupled {g["coupled"]}',
        f'D >= {g["first_dimension"]}, weighted {g["weighted"]}, equal {g["equal"]}, gap {g["gap"]}',
        f'Park base {a["small"]}, doubled upper {a["doubled"]}, even and remaining modes {a["park_modes"]}']
    for key in ("historical","cubic","continuous","grid"):
        diagonal,ratio,lower = report["ratios"][key]
        lines.append(f'Park {key}, multisets {report["multisets"][key]}, diagonal {diagonal}, ratio {ratio}, lower {lower}')
    lines.extend([
        f'Nine modes {a["nine_modes"]}, patterns {n["patterns"]}, leaves {n["leaves"]}, depth {n["depth"]}',
        f'Nine new patterns {better["patterns"]}, leaves {better["leaves"]}, depth {better["depth"]}',
        f'Nine mass cap {n["cap"]} -> {better["cap"]}, reciprocal {better["reciprocal"]}, interval [{better["lower"]}, {a["nine_sites"]}]',
        f'Nine sign minimum {layer["sign_min"]}, two translates {layer["two_translate_min"]}, cases {len(layer["cases"])}',
        f'Nine t2 threshold {layer["t2_threshold"]}, margins {layer["margins"]}',
        f'Pair masses {p["masses"]}',
        f'Pair origin {p["origin"][0]} + {p["origin"][1]} sqrt(2) > {p["comparison"]}',
        f'Pair E Z = {p["EZ"]}, E f = {p["Ef"][0]} + ({p["Ef"][1]}) sqrt(2)',
        f'Pair new E Z = {report["new_pair"]["EZ"]}, E f coefficients {report["new_pair"]["Ef"]}',
        f'Tensor exclusion {h["lhs_floor"]} > {h["rhs_ceiling"]}, margin {h["separation"]}',
        f'Vardy fourth set {fourth["size"]}, words {fourth["words"]}, triangles {fourth["triangles"]}, copies {fourth["copies"]}',
        f'Vardy weighted slack {fourth["slack"]}, residual rank >= {fourth["rank_bound"]}, margin {fourth["margin"]} at {fourth["excluded_rank"]}',
        f'Vardy interval {report["headline"]["vardy"]}, remaining comparison counts {report["headline"]["counts"]}',
        f'Park spline controls {pack["controls"]}, products {report["spline_products"]}, threshold {pack["threshold"]}, peak bound {pack["peak"]}',
        f'Park spline diagonal {pack["diagonal"]}, ratio {pack["ratio"]}, interval {report["headline"]["park"]}',
        f'Nine tight patterns {best["patterns"]}, leaves {best["leaves"]}, depth {best["depth"]}, cap {best["cap"]}',
        f'Nine diagonal correction {report["tight"]["diagonal"]}, refined cap {report["tight"]["refined"]}, lower {best["lower"]}',
        f'Nine t2 >= {aligned["threshold"]}, minimum {aligned["minimum"]}, balanced margin {aligned["balanced_margin"]}',
        f'Nine middle bins {aligned["middle_bins"]}, margin {aligned["middle_margin"]}, small layer margins {aligned["tiny_margins"]}',
        f'Six generators, rank {short["rank"]}, modes {short["modes"]}, exponent tests {short["tests"]}, equal classes {short["uniform_classes"]}',
        f'D >= {short["first_dimension"]}, weighted {short["weighted"]}, equal {short["equal"]}, gap {short["gap"]}',
        'T170 checks',
        f'Vardy fifth set {fifth["size"]}, words {fifth["words"]}, edges {fifth["edges"]}, corrections {fifth["pairs"]}',
        f'Vardy triangles {fifth["triangles"]}, groups {fifth["groups"]}, auxiliary sites {fifth["auxiliary"]}',
        f'Vardy scale {fifth["scale"]} squared, constant {fifth["constant"]}, error {fifth["error"]}, slack {fifth["slack"]}',
        f'Vardy residual rank >= {fifth["rank"]}, interval {h6["vardy"]}, improving counts {h6["counts"]}',
        f'Tilted representatives {t["representatives"]}, modes {t["modes"]}, minimum {t["minimum"]}, exponent tests {len(t["tests"])}',
        f'Tilted mixed costs {t["mixed"]}, ninth-root cases {t["cases"]}',
        f'D >= {t["first_dimension"]}, weighted {t["weighted"]}, equal {t["equal"]}, gap {t["gap"]}',
        f'Park raised products {report["raised_products"]}, threshold {u["threshold"]}, peak bound {u["peak"]}',
        f'Park raised diagonal {u["diagonal"]}, ratio {u["ratio"]}, lower {u["lower"]}',
        f'Park radial degree {radial_result["degree"]}, factors {radial_result["shells"]}, double roots {radial_result["double"]}',
        f'Park radial leaves and depths {radial_result["certificates"]}, ratio x1000 floor {radial_result["floor_milli"]}, interval {h6["park"]}',
        f'Nine patterns {l["patterns"]}, leaves {l["leaves"]}, depth {l["depth"]}, cap {l["cap"]}',
        f'Nine diagonal {report["lower"]["diagonal"]}, refined cap {h6["mass"]}, interval {h6["nine"]}',
        f'Nine t2 >= {w["threshold"]}, minimum {w["minimum"]}, budget {w["budget"]}, balanced margin {w["balanced"]}',
        f'Nine rank margins {w["ranks"]}, two-string margin {w["plain"]}, extra margin {w["extra"]}',
        f'Nine small-layer cases {w["regions"]}',
        'T186 checks',
        f'Vardy vertices {fr["vertices"]}, edges {fr["edges"]}, words {fr["words"]}, triangles {fr["triangles"]} including {fr["cross_triangles"]} at the base, groups {fr["groups"]}',
        f'Vardy tests {fr["tests"]}, squares {fr["squares"]} at {fr["anchors"]} anchors, scale {fr["scale"]}, total numerator {fr["mass"]}',
        f'Vardy constant {fr["constant"]}, cycle error {fr["cycle_error"]}, total loss {fr["cost"]}',
        f'Vardy residual rank >= {fr["rank"]}, interval {h7["vardy"]} on 7/2 < R^2 <= 4',
        f'Twelve representatives {d7["representatives"]}, modes {d7["modes"]}, minimum {d7["minimum"]}, mixed {d7["mixed"]}, ninth-root cases {d7["cases"]}',
        f'Twelve seventh degree derivative squares {d7["derivatives"]}, margin {d7["margin"]}',
        f'Compression pairs {d7["compression"]["pairs"]}, residual rank {d7["compression"]["residual"]}, spectral coefficient {d7["compression"]["spectral"]}',
        f'D >= {d7["first_dimension"]}, weighted {d7["weighted"]}, equal {d7["equal"]}, gap {d7["gap"]}',
        f'Park parity degree {p7["degree"]}, integer tests {p7["shells"]}, tail tests {p7["tails"]}, leaves and depths {p7["certificates"]}',
        f'Park parity ratio x1000 floor {p7["floor_milli"]}, interval {h7["park"]}',
        f'Nine unrestricted {h7["nine"]}, t2 >= {c7["threshold"]} minimum {c7["minimum"]}, energy {c7["energy"]}',
        f'Nine balanced margin {c7["balanced"]}, all triples {c7["plain"]}, extra {c7["extra"]}, ranks {c7["ranks"]}',
        f'Nine bins {c7["bins"]}, envelope margins {c7["envelope"]}, cell cases {c7["rows"]}',
        'T194 checks',
        f'Vardy {h8["vardy"]} on 7/2 < R^2 <= 4, two-site gap [dimension, weighted, equal] {h8["gap"]}',
        f'Dimension eleven {g8["modes"]} modes, weighted and equal {h8["dimension11"]}, valid from D = {g8["first_dimension"]}',
        f'Projected exponents {g8["phases"]}, unweighted second sum {g8["uniform_sum"]}, quartic factors {g8["quartic"]}',
        f'Axis family {h8["chamber"]}, mode classes {g8["classes"]}, small ranks {g8["ranks"]}',
        f'Park degree {p8["degree"]}, shell tests {p8["shells"]}, tails {p8["tails"]}, leaves and depths {p8["certificates"]}',
        f'Park ratio x1000 floor {p8["floor_milli"]}, interval {h8["park"]}',
        f'Nine unrestricted {h8["nine"]}, t2 >= {h8["threshold"]} minimum {c8["minimum"]}, energy {c8["energy"]}',
        f'Nine rank margins {c8["ranks"]}, balanced {c8["balanced"]}, plain {c8["plain"]}, extra {c8["extra"]}',
        f'Nine bins {c8["bins"]}, cell cases {c8["rows"]}',
        f'C++20 relative signs {report["strings"]["signs"]}, near triples {report["strings"]["near"]}, distant {report["strings"]["far"]}, outside {report["strings"]["checks"]}',
        f'Nine relative signs {len(c8["relative"])}, close margin {c8["near"]}, distant margin {c8["distant"]}',
        'C11 UBSan and signed overflow checks on both complete traversals',
        'All exact checks passed' ])
    return "\n".join(lines)+"\n"


def integrity(output):
    # The separate arithmetic comparisons above do not rely on this final seal.
    files=sorted(ROOT.iterdir())
    assert all(p.is_file() and not p.is_symlink() and p.name.isascii() for p in files)
    assert all(p.suffix in (".py",".c",".cpp",".json") or p.name in
               {"summary.md","paperC_v8.md","proof.md","ubsan.txt","receipt.txt","mutations.txt","stderr.txt","SHA256SUMS"}
               for p in files)
    assert {"summary.md","paperC_v8.md","proof.md","ubsan.txt","mutations.txt"} <= {p.name for p in files}
    manifest="".join(sha256(p.read_bytes()).hexdigest()+"  "+p.name+"\n"
                     for p in files if p.name!="SHA256SUMS")
    assert (ROOT/"SHA256SUMS").read_bytes()==manifest.encode()
    assert (ROOT/"receipt.txt").read_bytes()==output.encode()
    assert (ROOT/"stderr.txt").read_bytes()==b""
    assert not any(b"wit"+b"ness" in p.read_bytes().lower() for p in files)
    assert audits.bundle()==35


if __name__ == "__main__":
    result = verify(inputs(),load("claims.json"))
    output = receipt(result)
    integrity(output)
    sys.stdout.write(output)
