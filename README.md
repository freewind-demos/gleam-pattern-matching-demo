# Gleam 模式匹配

## 简介

本 Demo 展示 Gleam 语言中强大的模式匹配功能。

模式匹配（Pattern Matching）是函数式编程的核心特性，允许你根据数据结构的不同形态执行不同的逻辑。

## 基本原理

模式匹配可以应用于：
- 基本类型值
- 元组
- 列表
- 自定义类型
- Result/Option 类型

## 启动和使用

### 运行环境

- Gleam 1.0+

### 运行

```bash
gleam run
```

## 教程

### 匹配基本值

```gleam
let num = 5

let description = case num {
  0 -> "零"
  n if n < 0 -> "负数"
  n if n > 100 -> "大数"
  _ -> "其他"
}
```

### 匹配元组

```gleam
let point = #(3, 4)

let result = case point {
  #(0, 0) -> "原点"
  #(x, 0) -> "X轴上"
  #(0, y) -> "Y轴上"
  #(x, y) -> "在象限中"
}
```

### 匹配列表

```gleam
let list1 = [1, 2, 3]

let result = case list1 {
  [] -> "空列表"
  [x] -> "单元素"
  [x, y] -> "双元素"
  [x, ..rest] -> "首元素: x"
}
```

## 关键代码详解

```gleam
import gleam/io
import gleam/int
import gleam/list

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

  // 匹配列表
  let list1 = [1, 2, 3]
  let list_desc = case list1 {
    [] -> "空列表"
    [x] -> "单元素: " <> int.to_string(x)
    [x, y] -> "双元素: " <> int.to_string(x) <> ", " <> int.to_string(y)
    [x, ..rest] -> "首元素: " <> int.to_string(x) <> ", 剩余: " <> int.to_string(list.length(rest))
  }
  io.println(list_desc)
}
```

## 总结

- 使用 `case ... of` 进行模式匹配
- 可以匹配值、元组、列表、自定义类型
- 使用守卫条件添加额外判断
- 使用 `_` 作为通配符匹配剩余情况
