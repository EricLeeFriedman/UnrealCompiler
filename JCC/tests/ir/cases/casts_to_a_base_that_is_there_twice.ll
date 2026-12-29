target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?taken@@YAH$$QEAUI@@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [16 x i8], align 4
  %v35 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v34, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v35, i64 4
  %t2 = call i32 @"??$casts@UE@@@@YAHAEAUE@@PEAUI@@@Z"(ptr %v34, ptr %v35)
  %t3 = mul nsw i32 %t2, 4
  %t4 = call i32 @"?taken@@YAH$$QEAUI@@@Z"(ptr %v34)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?taken@@YAH$$QEAUI@@@Z"(ptr %v34)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$casts@UE@@@@YAHAEAUE@@PEAUI@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

$"??$casts@UE@@@@YAHAEAUE@@PEAUI@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

