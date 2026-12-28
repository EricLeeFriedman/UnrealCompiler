target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v35 = alloca [4 x i8], align 4
  %v38 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 21, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 8, i1 false)
  store ptr @"?visit@@YAHAEBUProvider@data@@H@Z", ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v38, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"?walk@Storage@@SAHAEBUProvider@data@@U?$Function@$$A6AHAEBUProvider@data@@H@Z@@@Z"(ptr %v35, i64 %t0)
  ret i32 %t1
}

define internal i32 @"?visit@@YAHAEBUProvider@data@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v32, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?walk@Storage@@SAHAEBUProvider@data@@U?$Function@$$A6AHAEBUProvider@data@@H@Z@@@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v29 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v26, align 8
  store i64 %a1, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %v26, align 8
  %t2 = call i32 %t0(ptr %t1, i32 2)
  ret i32 %t2
}

$"?walk@Storage@@SAHAEBUProvider@data@@U?$Function@$$A6AHAEBUProvider@data@@H@Z@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

