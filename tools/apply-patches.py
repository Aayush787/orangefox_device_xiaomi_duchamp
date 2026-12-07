#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""Verify complete patch stacks against pinned upstream revisions; apply only on request."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile

DEVICE = Path(__file__).resolve().parents[1]


def git(repo, *args, env=None, check=True):
    return subprocess.run(['git','-C',str(repo),*map(str,args)], env=env,
                          stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=check)


def inspect(repo, expected, patches):
    if git(repo,'rev-parse','HEAD').stdout.decode().strip()!=expected:
        raise RuntimeError(f'{repo}: unexpected HEAD; review/rebase patches before upgrading')
    if git(repo,'diff','--cached','--quiet','HEAD',check=False).returncode:
        raise RuntimeError(f'{repo}: staged changes; refusing to proceed')
    if not patches:
        raise RuntimeError(f'{repo}: no patches')
    with tempfile.TemporaryDirectory(prefix='duchamp-index-') as td:
        env = dict(os.environ, GIT_INDEX_FILE=str(Path(td)/'index'))
        git(repo,'read-tree',expected,env=env)
        for patch in patches:
            # Existing patches are byte-preserved; outer diff context whitespace is not a source error.
            strict = git(repo,'apply','--cached','--check','--whitespace=error-all',patch,env=env,check=False)
            if strict.returncode:
                print(f'  NOTE: strict whitespace check flagged historical patch {patch.name}; validating unchanged bytes')
            git(repo,'apply','--cached','--whitespace=nowarn',patch,env=env)
        same = git(repo,'diff','--quiet','--',env=env,check=False).returncode == 0
        extras = git(repo,'ls-files','--others','--exclude-standard','-z',env=env).stdout
        if same and not extras:
            return 'patched'
        clean = not git(repo,'status','--porcelain','--untracked-files=all').stdout
        if clean:
            return 'clean'
        changed = git(repo,'diff','--name-only','--',env=env).stdout.decode(errors='replace')
        raise RuntimeError(f'{repo}: live source differs from both clean and fully replayed states\n{changed}\nExtra files: {extras.decode(errors="replace").replace(chr(0)," ")}')


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--top',type=Path,default=DEVICE.parents[2])
    ap.add_argument('--apply',action='store_true')
    args=ap.parse_args()
    data=json.loads((DEVICE/'manifests/source-revisions.json').read_text())
    plans=[]
    for component, item in data['patch_projects'].items():
        repo=args.top/item['path']
        patches=sorted((DEVICE/'patches'/component).glob('*.patch'))
        state=inspect(repo,item['revision'],patches)
        print(f'{item["path"]}: {state} ({len(patches)} patches)')
        plans.append((repo,item['revision'],patches,state))
    if not args.apply:
        if any(x[3]!='patched' for x in plans):
            raise RuntimeError('Source is not fully patched; run tools/apply-patches.py --apply')
        return
    # All projects are preflighted before the first change. Never reset a project.
    for repo,rev,patches,state in plans:
        if state=='clean':
            for patch in patches:
                git(repo,'apply','--check','--whitespace=nowarn',patch)
                git(repo,'apply','--whitespace=nowarn',patch)
            if inspect(repo,rev,patches)!='patched':
                raise RuntimeError(f'{repo}: post-apply verification failed')
    print('PASS: complete patch stacks verified')

if __name__=='__main__':
    try:
        main()
    except (RuntimeError,subprocess.CalledProcessError) as e:
        print(f'ERROR: {e}')
        if isinstance(e,subprocess.CalledProcessError):
            print(e.stderr.decode(errors='replace'))
        raise SystemExit(1)
