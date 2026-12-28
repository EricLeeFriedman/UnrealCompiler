target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?barrier@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  call void asm sideeffect "", "r,~{memory},~{dirflag},~{fpsr},~{flags}"(ptr %t0)
  %t1 = load ptr, ptr %v11, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?guard@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = call i32 asm sideeffect "", "=r,0,~{dirflag},~{fpsr},~{flags}"(i32 %t0)
  store i32 %t1, ptr %v13, align 4
  %t2 = load i32, ptr %v13, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define dso_local i32 @"?addone@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = call i32 asm sideeffect "leal 1($1), $0", "=r,r,~{dirflag},~{fpsr},~{flags}"(i32 %t0)
  store i32 %t1, ptr %v17, align 4
  %t2 = load i32, ptr %v17, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca i32, align 4
  store i32 4, ptr %v19, align 4
  %t0 = call i32 @"?barrier@@YAHPEAH@Z"(ptr %v19)
  %t1 = call i32 @"?guard@@YAHH@Z"(i32 10)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?addone@@YAHH@Z"(i32 41)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

