push:
    git add . && git commit -m "$(date '+%Y-%m-%d %H:%M:%S')" && git push

pull:
    git fetch && git pull

merge:
    git fetch && git merge

sync: merge push

clean:
    rm -rf latex.out/
