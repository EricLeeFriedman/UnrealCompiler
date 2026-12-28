target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@W4<unnamed-enum-A>@?1??run@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??run@@YAHXZ@@Z"(i32 1)
  %t1 = call i32 @"??$f@W4<unnamed-enum-A>@?1??run@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??run@@YAHXZ@@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$f@W4Named@?1??run@@YAHXZ@@@YAHW4Named@?1??run@@YAHXZ@@Z"(i32 3)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"??$f@W4<unnamed-enum-A>@?1??run@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??run@@YAHXZ@@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$f@W4Named@?1??run@@YAHXZ@@@YAHW4Named@?1??run@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  ret i32 %t0
}

$"??$f@W4Named@?1??run@@YAHXZ@@@YAHW4Named@?1??run@@YAHXZ@@Z" = comdat any

