target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?Add@F@@QEAAXW4E@@@Z"(ptr %this, i8 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  %t0 = load i8, ptr %v27, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??_5M@N@@YAAEAW4E@@AEAW42@W42@@Z"(ptr %t1, i8 %t0)
  %t3 = load i8, ptr %v27, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = call i8 @"??UM@N@@YA?AW4E@@W42@0@Z"(i8 %t5, i8 1)
  %t7 = call i8 @"??UM@N@@YA?AW4E@@W42@0@Z"(i8 %t6, i8 %t3)
  %t8 = load ptr, ptr %this.addr, align 8
  store i8 %t7, ptr %t8, align 1
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v31, i8 0, i64 1, i1 false)
  store i8 2, ptr %v31, align 1
  call void @"?Add@F@@QEAAXW4E@@@Z"(ptr %v31, i8 1)
  %t0 = load i8, ptr %v31, align 1
  %t1 = zext i8 %t0 to i32
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??_5M@N@@YAAEAW4E@@AEAW42@W42@@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca i8, align 1
  store ptr %a0, ptr %v16, align 8
  store i8 %a1, ptr %v17, align 1
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load i8, ptr %v17, align 1
  %t3 = zext i8 %t1 to i32
  %t4 = zext i8 %t2 to i32
  %t5 = or i32 %t3, %t4
  %t6 = trunc i32 %t5 to i8
  %t7 = load ptr, ptr %v16, align 8
  store i8 %t6, ptr %t7, align 1
  ret ptr %t7
}

$"??_5M@N@@YAAEAW4E@@AEAW42@W42@@Z" = comdat any

define linkonce_odr dso_local i8 @"??UM@N@@YA?AW4E@@W42@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v19 = alloca i8, align 1
  %v20 = alloca i8, align 1
  store i8 %a0, ptr %v19, align 1
  store i8 %a1, ptr %v20, align 1
  %t0 = load i8, ptr %v19, align 1
  %t1 = load i8, ptr %v20, align 1
  %t2 = zext i8 %t0 to i32
  %t3 = zext i8 %t1 to i32
  %t4 = or i32 %t2, %t3
  %t5 = trunc i32 %t4 to i8
  ret i8 %t5
}

$"??UM@N@@YA?AW4E@@W42@0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

