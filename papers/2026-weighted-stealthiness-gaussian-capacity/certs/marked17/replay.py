"""Run the Fourier and marked tests in increasing dimension."""
from endpoints import dims

def verify(run):
    rows = []
    for d in dims:
        if d == 3:
            run('marked17', 'dual3.py')
        else:
            run('marked17', 'dual.py' if d < 9 else 'shells.py', str(d))
        output = run('marked17', 'boxes.py', str(d))
        assert f'curvature check {d} passed' in output
        row, = [line for line in output.splitlines() if line.startswith('PASS ')]
        dimension, upper, lower, gap, boxes, remaining = map(int,row.split()[1:])
        assert d == dimension and lower-upper == gap > 0 and remaining == 0
        rows.append(boxes)
    assert len(rows) == 17 and sum(rows) == 10164372
    print('17 dimensions,', sum(rows), 'boxes, 0 unresolved')

if __name__ == '__main__':
    import sys
    from pathlib import Path
    sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
    from replay_all import run
    verify(run)
