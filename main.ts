import * as fs from 'fs';

function main() {
  const sizeX = 10000;
  const sizeY = 10000;

  const colors: Buffer[] = new Array(101);
  for (let i = 1; i <= 99; i++) {
    colors[i] = Buffer.from(`${(i * 5) % 256} ${(i * 10) % 256} ${(i * 20) % 256} `);
  }
  colors[100] = Buffer.from("0 0 0 ");

  const fileStream = fs.createWriteStream('mandelbrot.ppm', {
    highWaterMark: 64 * 1024
  });

  fileStream.write(`P3\n${sizeX} ${sizeY}\n255\n`);

  for (let y = 0; y < sizeY; y++) {
    const cy = -1.5 + (y / sizeY) * 3.0;

    for (let x = 0; x < sizeX; x++) {
      const cr = -2.0 + (x / sizeX) * 3.0;
      let zr = cr;
      let zi = cy;

      let i = 1;
      for (; i <= 99; i++) {
        if (zr * zr + zi * zi > 4.0) {
          break;
        }
        const nextZr = zr * zr - zi * zi + cr;
        zi = 2.0 * zr * zi + cy;
        zr = nextZr;
      }

      fileStream.write(colors[i]);
    }
    fileStream.write('\n');
  }

  fileStream.end();
  os.exit(0);
}

main();
