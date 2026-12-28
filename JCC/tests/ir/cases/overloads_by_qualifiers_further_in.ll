target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?one@@YAHAEBQEBQEAH@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  ret i32 1
}

define dso_local i32 @"?one@@YAHPEBQEBH@Z"(ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  ret i32 2
}

define dso_local i32 @"?two@@YAHAEBQEBQEBH@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  ret i32 1
}

define dso_local i32 @"?two@@YAHPEBQEAH@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 2
}

define dso_local i32 @"?three@@YAHPEBQEBQEBH@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  ret i32 1
}

define dso_local i32 @"?three@@YAHPEBQEBQEAH@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 2
}

define dso_local i32 @"?three@@YAHPEBQEBQEDH@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 4
}

define dso_local i32 @"?four@@YAHPEDSEAH@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  ret i32 1
}

define dso_local i32 @"?four@@YAHPEBQEAH@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 2
}

define dso_local i32 @"?five@@YAHPEBQEAX@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 1
}

define dso_local i32 @"?five@@YAHAEBQEDSEAX@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store i32 0, ptr %v34, align 4
  store ptr %v34, ptr %v35, align 8
  store ptr %v35, ptr %v36, align 8
  store ptr %v34, ptr %v37, align 8
  store ptr %v35, ptr %m0, align 8
  %t0 = call i32 @"?one@@YAHAEBQEBQEAH@Z"(ptr %m0)
  %t1 = call i32 @"?two@@YAHPEBQEAH@Z"(ptr %v35)
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?three@@YAHPEBQEBQEAH@Z"(ptr %v36)
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?four@@YAHPEBQEAH@Z"(ptr %v35)
  %t8 = mul nsw i32 1000, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?five@@YAHPEBQEAX@Z"(ptr %v37)
  %t11 = mul nsw i32 10000, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

