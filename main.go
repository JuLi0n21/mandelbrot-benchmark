package main

import (
	"bufio"
	"os"
	"strconv"
)

func main() {
	sizeX := 10000
	sizeY := 10000

	f, _ := os.Create("mandelbrot.ppm")
	defer f.Close()

	w := bufio.NewWriterSize(f, 64*1024)
	defer w.Flush()

	w.WriteString("P3\n" + strconv.Itoa(sizeX) + " " + strconv.Itoa(sizeY) + "\n255\n")

	var colors [101][]byte
	for i := 1; i <= 99; i++ {
		colors[i] = []byte(strconv.Itoa((i*5)%256) + " " + strconv.Itoa((i*10)%256) + " " + strconv.Itoa((i*20)%256) + " ")
	}
	colors[100] = []byte("0 0 0 ")

	for y := 0; y < sizeY; y++ {
		cy := -1.5 + float64(y)/float64(sizeY)*3.0
		for x := 0; x < sizeX; x++ {
			cr := -2.0 + float64(x)/float64(sizeX)*3.0
			zr, zi := cr, cy

			i := 1
			for ; i <= 99; i++ {
				if zr*zr+zi*zi > 4.0 {
					break
				}
				nextZr := zr*zr - zi*zi + cr
				zi = 2.0*zr*zi + cy
				zr = nextZr
			}

			w.Write(colors[i])
		}
		w.WriteByte('\n')
	}
}
