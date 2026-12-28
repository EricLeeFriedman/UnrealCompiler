target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca [1 x i8], align 1
  store i32 0, ptr %v24, align 4
  %t0 = call ptr @"??0Value@@QEAA@H@Z"(ptr %v25, i32 3)
  %t1 = call i16 @"??BValue@@QEBAFXZ"(ptr %v25)
  %t2 = sext i16 %t1 to i32
  switch i32 %t2, label %L3 [
    i32 3, label %L2
  ]
L2:
  %t3 = load i32, ptr %v24, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v24, align 4
  br label %L1
L3:
  %t5 = load i32, ptr %v24, align 4
  %t6 = add nsw i32 %t5, 100
  store i32 %t6, ptr %v24, align 4
  br label %L1
L1:
  %t7 = call i32 @"??BAlt@@QEBA?AW4E@@XZ"(ptr %v26)
  switch i32 %t7, label %L4 [
    i32 0, label %L5
    i32 1, label %L6
  ]
L5:
  %t8 = load i32, ptr %v24, align 4
  %t9 = add nsw i32 %t8, 100
  store i32 %t9, ptr %v24, align 4
  br label %L4
L6:
  %t10 = load i32, ptr %v24, align 4
  %t11 = add nsw i32 %t10, 10
  store i32 %t11, ptr %v24, align 4
  br label %L4
L4:
  %t12 = load i32, ptr %v24, align 4
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0Value@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Value@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i16 @"??BValue@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i32 %t1 to i16
  ret i16 %t2
}

$"??BValue@@QEBAFXZ" = comdat any

define linkonce_odr dso_local i32 @"??BAlt@@QEBA?AW4E@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BAlt@@QEBA?AW4E@@XZ" = comdat any

