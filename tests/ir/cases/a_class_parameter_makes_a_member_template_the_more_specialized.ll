target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca i32, align 4
  %v48 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 4, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0USteal@@@?$Op@UTree@@$00@@QEAA@AEAUTree@@USteal@@@Z"(ptr %v46, ptr %v45, i8 %t0)
  store i32 0, ptr %v47, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call ptr @"??$?0HUSteal@@@?$Op@UTree@@$0A@@@QEAA@AEAHUSteal@@@Z"(ptr %v48, ptr %v47, i8 %t2)
  %t4 = load i32, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m2, i8 0, i64 1, i1 false)
  %t5 = load i8, ptr %m2, align 1
  %t6 = call i32 @"??$f@USteal@@@?$Op@UTree@@$00@@QEAAHAEAUTree@@USteal@@@Z"(ptr %v46, ptr %v45, i8 %t5)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t4, %t7
  %t9 = load i32, ptr %v48, align 4
  %t10 = mul nsw i32 %t9, 100000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$f@HH@?$Op@UTree@@$00@@QEAAHAEAHH@Z"(ptr %v46, ptr %v47, i32 1)
  %t13 = mul nsw i32 %t12, 10000000
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??$?0USteal@@@?$Op@UTree@@$00@@QEAA@AEAUTree@@USteal@@@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store i8 %a1, ptr %v24, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0USteal@@@?$Op@UTree@@$00@@QEAA@AEAUTree@@USteal@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0HUSteal@@@?$Op@UTree@@$0A@@@QEAA@AEAHUSteal@@@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  store i8 %a1, ptr %v30, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 100, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0HUSteal@@@?$Op@UTree@@$0A@@@QEAA@AEAHUSteal@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@USteal@@@?$Op@UTree@@$00@@QEAAHAEAUTree@@USteal@@@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  store i8 %a1, ptr %v35, align 1
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  ret i32 %t2
}

$"??$f@USteal@@@?$Op@UTree@@$00@@QEAAHAEAUTree@@USteal@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@HH@?$Op@UTree@@$00@@QEAAHAEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  store i32 %a1, ptr %v41, align 4
  ret i32 200
}

$"??$f@HH@?$Op@UTree@@$00@@QEAAHAEAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

