import gleam/io
import gleam/int
import gleam/result

pub fn main() -> Nil {
  // 基本模式匹配
  let num = 5
  let description = case num {
    0 -> "零"
    n if n < 0 -> "负数"
    n if n > 100 -> "大数"
    _ -> "正数"
  }
  io.println(int.to_string(num) <> ": " <> description)

  // 匹配元组
  let point = #(3, 4)
  let origin = case point {
    #(0, 0) -> "原点"
    #(x, 0) -> "X轴上，x=" <> int.to_string(x)
    #(0, y) -> "Y轴上，y=" <> int.to_string(y)
    #(x, y) -> "在象限中: (" <> int.to_string(x) <> ", " <> int.to_string(y) <> ")"
  }
  io.println(origin)

  // 匹配 Result
  let ok_result = Ok(42)
  let result_val = case ok_result {
    Ok(value) -> "成功: " <> int.to_string(value)
    Error(reason) -> "失败: " <> reason
  }
  io.println(result_val)

  // 匹配列表
  let list1 = [1, 2, 3]
  let list_desc = case list1 {
    [] -> "空列表"
    [x] -> "单元素: " <> int.to_string(x)
    [x, y] -> "双元素: " <> int.to_string(x) <> ", " <> int.to_string(y)
    [x, ..rest] -> "首元素: " <> int.to_string(x) <> ", 剩余: " <> int.to_string(list.length(rest))
  }
  io.println(list_desc)

  io.println("=== Demo 完成 ===")
}

import gleam/list
