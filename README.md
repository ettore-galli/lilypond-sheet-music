# LILYPOND

## Lilypond setup

```sh
docker build -t lilypond-runtime -f ci/Dockerfile .
```

## Basic usage

Enter the environment

```sh
./lilyenv.sh 
```

Compile the source file (lilypond only)

```sh
lilypond -o /created /music/source/my-source-file.ly 
```

Full make (reformat and lilypond)

```sh
lilymake /music/source/my-source-file.ly 
```
