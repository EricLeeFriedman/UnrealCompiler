target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??2@YAPEAX_KPEAXH@Z"(i64 %a0, ptr %a1, i32 %a2) {
L0:
  %v11 = alloca i64, align 8
  %v12 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store i64 %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  store i32 %a2, ptr %v13, align 4
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

define dso_local ptr @"??2@YAPEAX_KPEAXHH@Z"(i64 %a0, ptr %a1, i32 %a2, i32 %a3) {
L0:
  %v15 = alloca i64, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store i64 %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  store i32 %a2, ptr %v17, align 4
  store i32 %a3, ptr %v18, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v18, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v16, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %v16, align 8
  ret ptr %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  store i32 0, ptr %v37, align 4
  %t0 = call i32 @"??$c_f@HH@@YAHHH@Z"(i32 1, i32 2)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$c_g@PEAXH@@YAHPEAXH@Z"(ptr %v37, i32 4)
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v37, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$c_f@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca ptr, align 8
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = load i32, ptr %v39, align 4
  %t2 = call ptr @"??2@YAPEAX_KPEAXHH@Z"(i64 4, ptr %v28, i32 %t1, i32 %t0)
  %t3 = call ptr @"??0P@@QEAA@XZ"(ptr %t2)
  store ptr %t2, ptr %v29, align 8
  %t4 = load ptr, ptr %v29, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"??$c_f@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_g@PEAXH@@YAHPEAXH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store i32 %a1, ptr %v40, align 4
  store i32 0, ptr %v34, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = load ptr, ptr %v39, align 8
  %t2 = call ptr @"??2@YAPEAX_KPEAXHH@Z"(i64 4, ptr %t1, i32 %t0, i32 3)
  %t3 = load i32, ptr %v34, align 4
  store i32 %t3, ptr %t2, align 4
  store ptr %t2, ptr %v35, align 8
  %t4 = load ptr, ptr %v35, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  ret i32 %t6
}

$"??$c_g@PEAXH@@YAHPEAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@@QEAA@XZ" = comdat any

