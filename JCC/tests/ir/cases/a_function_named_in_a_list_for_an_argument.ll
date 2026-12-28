target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?take@@YAH$$QEAP6AHH@Z@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(i32 5)
  ret i32 %t2
}

define dso_local i32 @"?take@@YAHH@Z"(i32 %a0) {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  store ptr @"?twice@@YAHH@Z", ptr %m0, align 8
  %t0 = call ptr @"??0Pointer@@QEAA@$$QEAP6AHH@Z@Z"(ptr %v47, ptr %m0)
  store ptr @"?twice@@YAHH@Z", ptr %m1, align 8
  %t1 = call ptr @"??0Const@@QEAA@AEBQ6AHH@Z@Z"(ptr %v48, ptr %m1)
  store ptr @"?twice@@YAHH@Z", ptr %m2, align 8
  %t2 = call ptr @"??0Tmpl@@QEAA@$$QEAP6AHH@Z@Z"(ptr %v49, ptr %m2)
  %t3 = load i32, ptr %v47, align 4
  %t4 = load i32, ptr %v48, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v49, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  store ptr @"?twice@@YAHH@Z", ptr %m3, align 8
  %t10 = call i32 @"?take@@YAH$$QEAP6AHH@Z@Z"(ptr %m3)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0Pointer@@QEAA@$$QEAP6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(i32 2)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Pointer@@QEAA@$$QEAP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Const@@QEAA@AEBQ6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(i32 3)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Const@@QEAA@AEBQ6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Tmpl@@QEAA@$$QEAP6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(i32 4)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Tmpl@@QEAA@$$QEAP6AHH@Z@Z" = comdat any

