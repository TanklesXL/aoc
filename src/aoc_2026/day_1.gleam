import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/pair
import gleam/result
import gleam/string

pub fn parse(input: String) -> List(#(Int, Int)) {
  {
    use acc, l <- list.try_fold(
      over: string.split(input, "\n"),
      from: dict.new(),
    )
    use key <- result.map(int.parse(l))
    use val <- dict.upsert(acc, key)
    option.unwrap(val, 0) + 1
  }
  |> result.map(dict.to_list)
  |> result.unwrap([])
}

fn solve(
  from input: List(#(Int, Int)),
  with sort: fn(Int, Int) -> order.Order,
) -> Int {
  list.sort(input, fn(a, b) { sort(a.1, b.1) })
  |> list.take(3)
  |> list.map(pair.first)
  |> int.product
}

pub fn pt_1(input: List(#(Int, Int))) -> Int {
  solve(from: input, with: fn(a, b) { int.compare(b, a) })
}

pub fn pt_2(input: List(#(Int, Int))) -> Int {
  solve(from: input, with: int.compare)
}
