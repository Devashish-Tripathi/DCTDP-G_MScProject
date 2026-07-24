# Git commands quickview

## General Workflow

~~~bash
git status

git diff

git add .

git commit -m "comment"

git push

~~~

## Check Changes

`git status`: Use before commits to check what has changed

`git diff`: Line by line difference

`git remote -v`: Check to see if connected to right repo

## Add stuff

`git add .`: Set every change up for addition

`git add fname.ext`: Above but for one file

`git commit -m "comment"`: Create a commit with a comment, ready for push

`git push`: Upload to gitlab

## Download (and restore) stuff

`git pull`: Download latest version

`git restore fname.ext`: restores fname to latest commit

`git restore --staged fname.ext`: removes fname from staging without deleting edits

`git restore --source=<commit_id> fname.ext`: restore fname to specific commit version

## Branches

`git switch -c bname`: create and switch to branch bname

`git switch bname`: switch to branch bname

`git restore --staged fname.ext`: removes fname from staging without deleting edits

`git branch`: get all the local branches
