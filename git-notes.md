# git

## git pull

### when the base of current and remote branches differ - with rebase

```bash
git pull --rebase=true
```

## git checkout

### create a branch from commit-hash

```bash
git checkout -b <new-branch-name> <commit-hash>
```

## git cherry-pick

### cherry-pick with better algorithm

[cherry-pick algorithms](https://luppeng.wordpress.com/2020/10/10/when-to-use-each-of-the-git-diff-algorithms/)

```bash
git cherry-pick -Xhistogram
```

## git reset

### remove last commit (keep changes)

```bash
git reset HEAD^ --soft
```

### remove last commit (do not keep changes)

```bash
git reset HEAD^ --hard
```

## git diff-tree

### List of all files changed in a commit

```bash
git diff-tree --no-commit-id --name-only -r <commit-ish>
```

## git stash

[git stash docs](https://git-scm.com/book/en/v2/Git-Tools-Stashing-and-Cleaning)

### Saving current state of unstaged changes to tracked files

```bash
git stash -k
```

### Saving current state including untracked files

```bash
git stash -u
```

### Delete all stored stashes

```bash
git stash clear
```

### Show list of all saved stashes

```bash
git stash list
```

### Show the contents of any stash in patch form

```bash
git stash show -p <stash@{n}>
```

### Apply any stash without deleting from the stashed list

```bash
git stash apply <stash@{n}>
```

### Apply last stashed state and delete it from stashed list

```bash
git stash pop
```

### Apply last stashed state and stage it

```bash
git stash apply --index
```

### Saving current state interactively - only some chunks

```bash
git stash --patch
```

## git clean

### Before deleting untracked files/directory, do a dry run to get the list of these files/directories

```bash
git clean -n
```

### Forcefully remove untracked files

```bash
git clean -f
```

## git branch

### Rename a current branch

```bash
git branch -m <branch-name>
```

### Rename a branch

```bash
git branch -m <old-branch> <new-branch>
```

### Make a branch for a commit

```bash
git branch <branch-name> <commit-hash>
```

## git rebase

### edit/squash/ignore previous commits (N = number of commits to include in rebase)

```bash
git rebase --interactive HEAD~N
```

### Stash changes before rebasing

```bash
git rebase --autostash
```

### modify specified commit

1. rebase all commits later than specified 'bbc643cd' and modify base

    ```bash
    git rebase --interactive 'bbc643cd^'
    ```

2. modify base and ammend changes

    ```bash
    git commit --amend --no-edit
    ```

3. apply all later commits onto modified base

    ```bash
    git rebase --continue
    ```

### move N commits from current branch on top of <new_branch>
    
```bash
git rebase --onto <new_branch> HEAD~N
```

### move all commits after COMMIT_HASH from current branch on top of <new_branch>

```bash
git rebase --onto <new_branch> COMMIT_HASH
```

## git update-index

### Don’t consider changes for tracked file.

```bash
git update-index --assume-unchanged <file_name>
```

### Undo assume-unchanged

```bash
git update-index --no-assume-unchanged <file_name>
```

### Ignore one file on commit (e.g. Changelog).

```bash
git update-index --assume-unchanged Changelog;
```

```bash
git commit -a
```

```bash
git update-index --no-assume-unchanged Changelog
```

## git fixup

### Marks your commit as a fix of a previous commit

```bash
git commit --fixup <SHA-1>
```

### Squash fixup commits normal commits

```bash
git rebase -i --autosquash
```

## git add

### Interactive staging

[interactive staging docs](https://git-scm.com/book/en/v2/Git-Tools-Interactive-Staging)

```bash
git add -i
```

## misc

### Always rebase instead of merge on pull

```bash
git config --global pull.rebase true
```

### List all the alias and configs

```bash
git config --list
```

### Dry run. (any command that supports dry-run flag should do)

```bash
git clean -fd --dry-run
```

### stage git changes

```bash
git status --short | grep -E "^ M|^ D" | cut -c 4- | fzf --multi | xargs git add -u
```

## stacked branches

### --update-refs

```bash
git commit --fixup <A>

git rebase -i --autosquash --update-refs master

git push --force-with-lease origin \
  feature/A feature/B feature/C feature/D
```

### --update-refs with aliases

```bash
git fixup <commit>
git riau <base>
git pusho <branch1> ... <branchN>
```

## clean git branches

### only list 'date(last commited) - branch name'

```bash
git for-each-ref --sort=committerdate refs/heads/ --format='%(committerdate:short) %(refname:short)' | grep -vE "main|master|develop"
```

### safe select branches to delete

```bash
git for-each-ref --sort=committerdate refs/heads/ --format='%(committerdate:short) %(refname:short)' | \
grep -vE "main|master|develop" | \
fzf --multi --header="Select branches to DELETE (Tab to mark, Enter to confirm)" | \
awk '{print $2}' | xargs git branch -d
```

### select branches to FORCE delete

```bash
git for-each-ref --sort=committerdate refs/heads/ --format='%(committerdate:short) %(refname:short)' | \
grep -vE "main|master|develop" | \
fzf --multi --header="Select branches to DELETE (Tab to mark, Enter to confirm)" | \
awk '{print $2}' | xargs git branch -D
```

## diff

### delta

[git-delta github](https://github.com/dandavison/delta?tab=readme-ov-file)
[git-delta site](https://deb.griffo.io/install-latest-git-delta-in-ubuntu.html)

```bash
sudo apt install git-delta
```

## worktree

### create worktree copy with existing branch

```bash
git worktree ../repo-copy-branch-name branch-name
git worktree <path-to-worktree> <branch-name>
```

### remove

```bash
git worktree remove <path-to-worktree>
```
