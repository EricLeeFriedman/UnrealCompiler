target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"??6ds@@YA_KAEAUostream_@@_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i64, align 8
  store ptr %a0, ptr %v28, align 8
  store i64 %a1, ptr %v29, align 8
  %t0 = load i64, ptr %v29, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t0, %t1
  ret i64 %t2
}

define dso_local ptr @"??6@YAAEAUostream_@@AEAU0@AEBUthing@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v43, align 8
  ret ptr %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v67 = alloca i64, align 8
  %v68 = alloca i64, align 8
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca i64, align 8
  %v71 = alloca i64, align 8
  %v72 = alloca ptr, align 8
  %t0 = sext i32 3 to i64
  store i64 %t0, ptr %v67, align 8
  %t1 = sext i32 2 to i64
  store i64 %t1, ptr %v68, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 4, i1 false)
  store i32 0, ptr %v69, align 4
  %t2 = load i64, ptr %v67, align 8
  %t3 = call i64 @"??6ds@@YA_KAEAUostream_@@_K@Z"(ptr %v69, i64 %t2)
  store i64 %t3, ptr %v70, align 8
  %t4 = load i64, ptr %v67, align 8
  %t5 = call ptr @"??6ostream_@@QEAAAEAU0@_K@Z"(ptr %v69, i64 %t4)
  %t6 = load i64, ptr %v67, align 8
  store i64 %t6, ptr %v71, align 8
  %t7 = call ptr @"??$Check_LEImpl@_K_K@@YAPEAUstring_@@AEB_K0PEBD@Z"(ptr %v67, ptr %v68, ptr @.str.0)
  store ptr %t7, ptr %v72, align 8
  %t8 = load ptr, ptr %v72, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load ptr, ptr %v72, align 8
  %t11 = load i32, ptr %t10, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t12 = phi i32 [ %t11, %L1 ], [ 0, %L2 ]
  %t13 = load i64, ptr %v70, align 8
  %t14 = trunc i64 %t13 to i32
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t12, %t15
  %t17 = load i32, ptr %v69, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t16, %t18
  %t20 = load i64, ptr %v71, align 8
  %t21 = trunc i64 %t20 to i32
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??6ostream_@@QEAAAEAU0@_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v17, align 8
  %t0 = load i64, ptr %v17, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??6ostream_@@QEAAAEAU0@_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Check_LEImpl@_K_K@@YAPEAUstring_@@AEB_K0PEBD@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  store ptr %a2, ptr %v61, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v60, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = icmp ule i64 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  %t5 = load ptr, ptr %v59, align 8
  %t6 = load i64, ptr %t5, align 8
  %t7 = load ptr, ptr %v60, align 8
  %t8 = load i64, ptr %t7, align 8
  %t9 = load ptr, ptr %v61, align 8
  %t10 = call ptr @"??$Make@_K_K@@YAPEAUstring_@@_K0PEBD@Z"(i64 %t6, i64 %t8, ptr %t9)
  br label %L3
L3:
  %t11 = phi ptr [ null, %L1 ], [ %t10, %L2 ]
  ret ptr %t11
}

$"??$Check_LEImpl@_K_K@@YAPEAUstring_@@AEB_K0PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Make@_K_K@@YAPEAUstring_@@_K0PEBD@Z"(i64 %a0, i64 %a1, ptr %a2) comdat {
L0:
  %v51 = alloca i64, align 8
  %v52 = alloca i64, align 8
  %v53 = alloca ptr, align 8
  store i64 %a0, ptr %v51, align 8
  store i64 %a1, ptr %v52, align 8
  store ptr %a2, ptr %v53, align 8
  %t0 = load i64, ptr %v51, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load i64, ptr %v52, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?s@?1???$Make@_K_K@@YAPEAUstring_@@_K0PEBD@Z@4U1@A", align 4
  ret ptr @"?s@?1???$Make@_K_K@@YAPEAUstring_@@_K0PEBD@Z@4U1@A"
}

$"??$Make@_K_K@@YAPEAUstring_@@_K0PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

$"?s@?1???$Make@_K_K@@YAPEAUstring_@@_K0PEBD@Z@4U1@A" = comdat any

@"?s@?1???$Make@_K_K@@YAPEAUstring_@@_K0PEBD@Z@4U1@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

