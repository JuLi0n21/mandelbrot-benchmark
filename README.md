# Useless mandelbrot generation comparison vs go, gleam (bun) and bun

```
$ time gleam run

real	0m17,479s
user	0m17,210s
sys	  0m0,640s

$ time bun run main.ts

real	0m9,796s
user	0m11,669s
sys	  0m2,441s

$ time go run main.go

real	0m5,502s
user	0m4,486s
sys	  0m0,244s
```
