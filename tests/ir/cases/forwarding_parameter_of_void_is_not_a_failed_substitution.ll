target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v43 = alloca [1 x i8], align 1
  store i32 41, ptr %m1, align 4
  %t0 = call i32 @"??$call@UFn@@H@Invoker@@SAH$$QEAUFn@@$$QEAH@Z"(ptr %m0, ptr %m1)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$call@UFn@@H@Invoker@@SAH$$QEAUFn@@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"??RFn@@QEBAHH@Z"(ptr %t0, i32 %t2)
  ret i32 %t3
}

$"??$call@UFn@@H@Invoker@@SAH$$QEAUFn@@$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RFn@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??RFn@@QEBAHH@Z" = comdat any

