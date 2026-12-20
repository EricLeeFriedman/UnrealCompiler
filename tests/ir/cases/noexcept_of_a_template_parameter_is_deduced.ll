target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?quiet@@YAXXZ"() {
L0:
  ret void
}

define dso_local void @"?loud@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$take@$00@@YAXP6AXX_E@Z"(ptr @"?quiet@@YAXXZ")
  call void @"??$take@$0A@@@YAXP6AXXZ@Z"(ptr @"?loud@@YAXXZ")
  %t0 = call zeroext i1 @"??$is_quiet@$00@@YA_NP6AXX_E@Z"(ptr @"?quiet@@YAXXZ")
  %t1 = call zeroext i1 @"??$is_quiet@$0A@@@YA_NP6AXXZ@Z"(ptr @"?loud@@YAXXZ")
  %t2 = zext i1 %t0 to i32
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$take@$00@@YAXP6AXX_E@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret void
}

$"??$take@$00@@YAXP6AXX_E@Z" = comdat any

define linkonce_odr dso_local void @"??$take@$0A@@@YAXP6AXXZ@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret void
}

$"??$take@$0A@@@YAXP6AXXZ@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$is_quiet@$00@@YA_NP6AXX_E@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i1 true
}

$"??$is_quiet@$00@@YA_NP6AXX_E@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$is_quiet@$0A@@@YA_NP6AXXZ@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i1 false
}

$"??$is_quiet@$0A@@@YA_NP6AXXZ@Z" = comdat any

