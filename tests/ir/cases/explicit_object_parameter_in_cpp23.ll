target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  store i32 3, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 4, ptr %v28, align 4
  store i32 5, ptr %v29, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v27, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"?by_value@S@@QEAAHU1@@Z"(i32 %t0)
  %t2 = call i32 @"?by_ref@S@@QEAAHAEBU1@H@Z"(ptr %v27, i32 4)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$deduced@AEAUS@@@S@@QEAAHAEAU0@H@Z"(ptr %v27, i32 5)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$deduced@AEBUS@@@S@@QEAAHAEBU0@H@Z"(ptr %v28, i32 2)
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"?by_ref@S@@QEAAHAEBU1@H@Z"(ptr %v29, i32 1)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"??$deduced@AEAUD@@@S@@QEAAHAEAUD@@H@Z"(ptr %v29, i32 2)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?by_value@S@@QEAAHU1@@Z"(i32 %a0) comdat {
L0:
  %v14 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  ret i32 %t0
}

$"?by_value@S@@QEAAHU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?by_ref@S@@QEAAHAEBU1@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v17, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?by_ref@S@@QEAAHAEBU1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@AEAUS@@@S@@QEAAHAEAU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$deduced@AEAUS@@@S@@QEAAHAEAU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@AEBUS@@@S@@QEAAHAEBU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$deduced@AEBUS@@@S@@QEAAHAEBU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@AEAUD@@@S@@QEAAHAEAUD@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$deduced@AEAUD@@@S@@QEAAHAEAUD@@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

