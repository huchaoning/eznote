commit:
    git add . && git commit -m "$(date '+%Y-%m-%d %H:%M:%S')"

push: commit
    git push

pull:
    git fetch && git pull

merge:
    git fetch && git merge

sync: merge push

clean:
    rm -rf latex.out/

purge: clean
    rm -rf .git/
    rm -f LICENSE
    rm -f README.md
    rm -f .gitignore
    rm -f justfile
