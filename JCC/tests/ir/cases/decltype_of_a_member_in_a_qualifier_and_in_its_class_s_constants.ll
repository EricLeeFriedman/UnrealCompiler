target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?table@@3U?$Map@HM@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 8, i1 false)
  %t0 = call i32 @"?hash@Holder@@QEBAHJ@Z"(ptr %v37, i32 4)
  %t1 = call i32 @"?Hash@?$Funcs@H@@SAHH@Z"(i32 2)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = mul nsw i32 63, 1000
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 8, 100000
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?hash@Holder@@QEBAHJ@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = call i32 @"?Hash@?$Funcs@J@@SAHJ@Z"(i32 %t0)
  ret i32 %t1
}

$"?hash@Holder@@QEBAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"?Hash@?$Funcs@H@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?Hash@?$Funcs@H@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Hash@?$Funcs@J@@SAHJ@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?Hash@?$Funcs@J@@SAHJ@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

