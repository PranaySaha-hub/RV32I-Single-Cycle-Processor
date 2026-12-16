#!/usr/bin/env python3
"""
Compile the design once, run every test in a folder with tb_self.sv, print PASS/FAIL.
Usage: python3 run_tests.py [test_dir] [rtl_dir]
Defaults: tests/  and  rtl/ (or the current folder if there is no rtl/).
Needs Icarus Verilog (iverilog, vvp) on the PATH.
"""
import glob, os, subprocess, sys
tdir = sys.argv[1] if len(sys.argv) > 1 else 'tests'
rtl  = sys.argv[2] if len(sys.argv) > 2 else ('rtl' if os.path.isdir('rtl') else '.')
srcs = [f for f in glob.glob(os.path.join(rtl, '*.v'))] + [os.path.join('tb', 'tb_self.sv') if os.path.isfile(os.path.join('tb', 'tb_self.sv')) else 'tb_self.sv']
subprocess.run(['iverilog', '-g2012', '-o', 'sim_self'] + srcs, check=True)
tests = sorted(t[:-4] for t in glob.glob(os.path.join(tdir, '**', '*.hex'), recursive=True))
passed, failed = 0, []
for t in tests:
    out = subprocess.run(['vvp', '-n', 'sim_self', f'+TEST={t}'], capture_output=True, text=True).stdout
    lines = [l for l in out.splitlines() if l.startswith(('PASS', 'FAIL'))]
    ok = any(l.startswith('PASS') for l in lines)
    print(lines[-1] if lines else f'FAIL: {t} (no result)')
    if ok: passed += 1
    else:
        failed.append(t)
        for l in lines[:-1][:5]: print('   ', l)
print(f'\n{passed}/{len(tests)} tests PASS')
if failed: print('failing:', ', '.join(os.path.basename(f) for f in failed))
sys.exit(1 if failed else 0)
