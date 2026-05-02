import gleam/dict.{type Dict}
import gleam/int
import gleam/result
import gleam/string_tree.{type StringTree, append}
import simplifile

pub fn main() {
  let sizex = 10_000
  let sizey = 10_000
  let file = "mandelbrot.ppm"

  let _ =
    simplifile.write(
      file,
      "P3\n" <> int.to_string(sizex) <> " " <> int.to_string(sizey) <> "\n255\n",
    )

  let palette =
    range(from: 1, to: 100, with: dict.new(), run: fn(acc, i) {
      let col =
        int.to_string({ i * 5 } % 256)
        <> " "
        <> int.to_string({ i * 10 } % 256)
        <> " "
        <> int.to_string({ i * 20 } % 256)
        <> " "
      dict.insert(acc, i, col)
    })

  range(from: 0, to: sizey, with: Nil, run: fn(_, y) {
    let ci = -1.5 +. int.to_float(y) /. int.to_float(sizey) *. 3.0
    let row =
      range(from: 0, to: sizex, with: string_tree.new(), run: fn(s, x) {
        let cr = -2.0 +. int.to_float(x) /. int.to_float(sizex) *. 3.0
        let i = calc_pixel(1, cr, ci, cr, ci)

        let col = case i > 99 {
          True -> "0 0 0 "
          False -> result.unwrap(dict.get(palette, i), "0 0 0 ")
        }

        append(s, col)
      })

    let _ = simplifile.append(file, string_tree.to_string(row) <> "\n")
    Nil
  })
}

fn calc_pixel(i: Int, zr: Float, zi: Float, cr: Float, ci: Float) -> Int {
  case i > 99 || zr *. zr +. zi *. zi >. 4.0 {
    True -> i
    False ->
      calc_pixel(
        i + 1,
        zr *. zr -. zi *. zi +. cr,
        2.0 *. zr *. zi +. ci,
        cr,
        ci,
      )
  }
}

pub fn range(
  from start: Int,
  to stop: Int,
  with acc: acc,
  run reducer: fn(acc, Int) -> acc,
) -> acc {
  let increment = case start < stop {
    True -> 1
    False -> -1
  }
  range_loop(start, stop, increment, acc, reducer)
}

fn range_loop(
  current: Int,
  stop: Int,
  increment: Int,
  acc: acc,
  reducer: fn(acc, Int) -> acc,
) -> acc {
  case current == stop {
    True -> acc
    False -> {
      let acc = reducer(acc, current)
      let current = current + increment
      range_loop(current, stop, increment, acc, reducer)
    }
  }
}
