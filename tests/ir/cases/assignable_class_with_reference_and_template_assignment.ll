target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  %v32 = alloca [16 x i8], align 8
  %v33 = alloca [16 x i8], align 8
  store i32 1, ptr %v28, align 4
  store i32 2, ptr %v29, align 4
  store i32 3, ptr %v30, align 4
  store i32 4, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 16, i1 false)
  store ptr %v28, ptr %v32, align 8
  %t0 = getelementptr inbounds i8, ptr %v32, i64 8
  store ptr %v29, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 16, i1 false)
  store ptr %v30, ptr %v33, align 8
  %t1 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr %v31, ptr %t1, align 8
  %t2 = call ptr @"??$?4U?$pr@AEAHAEAH@@@?$pr@AEAHAEAH@@QEAAAEAU0@AEBU0@@Z"(ptr %v32, ptr %v33)
  %t3 = load i32, ptr %v28, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v29, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??$?4U?$pr@AEAHAEAH@@@?$pr@AEAHAEAH@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  store i32 %t2, ptr %t4, align 4
  %t5 = load ptr, ptr %v21, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load ptr, ptr %t10, align 8
  store i32 %t8, ptr %t11, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?4U?$pr@AEAHAEAH@@@?$pr@AEAHAEAH@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

