target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca i32, align 4
  %v45 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 1, ptr %v42, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 2, ptr %v43, align 4
  store i32 3, ptr %v44, align 4
  %t0 = call i32 @"??$make@AEBUD@@AEBUS@@AEAH@@YAHAEBUD@@AEBUS@@AEAH@Z"(ptr %v42, ptr %v43, ptr %v44)
  store i32 4, ptr %m0, align 4
  %t1 = call i32 @"??$make@AEBUD@@HAEAH@@YAHAEBUD@@$$QEAHAEAH@Z"(ptr %v42, ptr %m0, ptr %v44)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 5, ptr %m1, align 4
  %t4 = call i32 @"??$go@AEBUD@@U1@@C@@QEAAHAEBUD@@$$QEAU1@@Z"(ptr %v45, ptr %v42, ptr %m1)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$make@AEBUD@@AEBUS@@AEAH@@YAHAEBUD@@AEBUS@@AEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  store ptr %a2, ptr %v49, align 8
  store i32 0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %v34, align 4
  %t3 = load i32, ptr %v34, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v34, align 4
  %t6 = load i32, ptr %v34, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 3
  store i32 %t8, ptr %v34, align 4
  %t9 = load i32, ptr %v34, align 4
  ret i32 %t9
}

$"??$make@AEBUD@@AEBUS@@AEAH@@YAHAEBUD@@AEBUS@@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$make@AEBUD@@HAEAH@@YAHAEBUD@@$$QEAHAEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  store ptr %a2, ptr %v49, align 8
  store i32 0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %v34, align 4
  %t3 = load i32, ptr %v34, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v34, align 4
  %t6 = load i32, ptr %v34, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 3
  store i32 %t8, ptr %v34, align 4
  %t9 = load i32, ptr %v34, align 4
  ret i32 %t9
}

$"??$make@AEBUD@@HAEAH@@YAHAEBUD@@$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$go@AEBUD@@U1@@C@@QEAAHAEBUD@@$$QEAU1@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = trunc i64 2 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v47, align 8
  %t3 = load ptr, ptr %v48, align 8
  %t4 = load i32, ptr %t2, align 4
  %t5 = load i32, ptr %t3, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t1, %t6
  ret i32 %t7
}

$"??$go@AEBUD@@U1@@C@@QEAAHAEBUD@@$$QEAU1@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

