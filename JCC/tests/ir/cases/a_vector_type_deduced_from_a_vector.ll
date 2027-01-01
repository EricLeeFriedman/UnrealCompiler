target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  %v51 = alloca [4 x i32], align 4
  %v52 = alloca <4 x i32>, align 16
  %t0 = mul nsw i32 10, 16
  %t1 = add nsw i32 4, %t0
  %t2 = add nsw i32 %t1, 4294967295
  store i32 %t2, ptr %v50, align 4
  %t3 = load i32, ptr %v50, align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = add nsw i32 %t4, 404
  %t6 = add nsw i32 %t5, 116
  %t7 = add nsw i32 %t6, 4294967295
  store i32 %t7, ptr %v50, align 4
  %t8 = load i32, ptr %v50, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = call i32 @"??$counted@H$03@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> zeroinitializer)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"??$counted@F$07@@YAHT?$__vector@F$07@__clang@@@Z"(<8 x i16> zeroinitializer)
  %t13 = add nsw i32 %t11, %t12
  %t14 = add nsw i32 %t13, 4
  store i32 %t14, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 16, i1 false)
  store i32 1, ptr %v51, align 4
  %t15 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 2, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 3, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %v51, i64 12
  store i32 4, ptr %t17, align 4
  %t18 = call <4 x i32> @"??$load@T?$__vector@H$03@__clang@@@@YA?AT?$__vector@H$03@__clang@@PEBH@Z"(ptr %v51)
  store <4 x i32> %t18, ptr %v52, align 1
  %t19 = load i32, ptr %v50, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %v52, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t20, %t25
  %t27 = sext i32 3 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %v52, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t26, %t30
  ret i32 %t31
}

define linkonce_odr dso_local i32 @"??$counted@H$03@@YAHT?$__vector@H$03@__clang@@@Z"(<4 x i32> %a0) comdat {
L0:
  %v33 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v33, align 1
  %t0 = sext i32 100 to i64
  %t1 = mul i64 %t0, 4
  %t2 = add i64 4, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$counted@H$03@@YAHT?$__vector@H$03@__clang@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$counted@F$07@@YAHT?$__vector@F$07@__clang@@@Z"(<8 x i16> %a0) comdat {
L0:
  %v33 = alloca <8 x i16>, align 16
  store <8 x i16> %a0, ptr %v33, align 1
  %t0 = sext i32 100 to i64
  %t1 = mul i64 %t0, 2
  %t2 = add i64 8, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$counted@F$07@@YAHT?$__vector@F$07@__clang@@@Z" = comdat any

define linkonce_odr dso_local <4 x i32> @"??$load@T?$__vector@H$03@__clang@@@@YA?AT?$__vector@H$03@__clang@@PEBH@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  %v47 = alloca <4 x i32>, align 16
  %v48 = alloca i32, align 4
  store ptr %a0, ptr %v44, align 8
  store <4 x i32> zeroinitializer, ptr %v47, align 1
  store i32 0, ptr %v48, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v48, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v44, align 8
  %t3 = load i32, ptr %v48, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v48, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v47, i64 %t10
  store i32 %t7, ptr %t11, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v48, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v48, align 4
  br label %L1
L4:
  %t14 = load <4 x i32>, ptr %v47, align 1
  ret <4 x i32> %t14
}

$"??$load@T?$__vector@H$03@__clang@@@@YA?AT?$__vector@H$03@__clang@@PEBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

