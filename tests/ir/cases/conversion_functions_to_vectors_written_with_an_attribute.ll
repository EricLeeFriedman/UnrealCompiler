target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v17 = alloca [16 x i8], align 8
  %v18 = alloca <8 x i16>, align 16
  %v19 = alloca <4 x i32>, align 16
  %t0 = trunc i32 1 to i8
  %t1 = insertelement <16 x i8> zeroinitializer, i8 %t0, i32 0
  %t2 = trunc i32 0 to i8
  %t3 = insertelement <16 x i8> %t1, i8 %t2, i32 1
  %t4 = trunc i32 2 to i8
  %t5 = insertelement <16 x i8> %t3, i8 %t4, i32 2
  %t6 = trunc i32 0 to i8
  %t7 = insertelement <16 x i8> %t5, i8 %t6, i32 3
  %t8 = trunc i32 3 to i8
  %t9 = insertelement <16 x i8> %t7, i8 %t8, i32 4
  %t10 = trunc i32 0 to i8
  %t11 = insertelement <16 x i8> %t9, i8 %t10, i32 5
  %t12 = trunc i32 4 to i8
  %t13 = insertelement <16 x i8> %t11, i8 %t12, i32 6
  %t14 = trunc i32 0 to i8
  %t15 = insertelement <16 x i8> %t13, i8 %t14, i32 7
  %t16 = trunc i32 5 to i8
  %t17 = insertelement <16 x i8> %t15, i8 %t16, i32 8
  %t18 = trunc i32 0 to i8
  %t19 = insertelement <16 x i8> %t17, i8 %t18, i32 9
  %t20 = trunc i32 6 to i8
  %t21 = insertelement <16 x i8> %t19, i8 %t20, i32 10
  %t22 = trunc i32 0 to i8
  %t23 = insertelement <16 x i8> %t21, i8 %t22, i32 11
  %t24 = trunc i32 7 to i8
  %t25 = insertelement <16 x i8> %t23, i8 %t24, i32 12
  %t26 = trunc i32 0 to i8
  %t27 = insertelement <16 x i8> %t25, i8 %t26, i32 13
  %t28 = trunc i32 8 to i8
  %t29 = insertelement <16 x i8> %t27, i8 %t28, i32 14
  %t30 = trunc i32 0 to i8
  %t31 = insertelement <16 x i8> %t29, i8 %t30, i32 15
  store <16 x i8> %t31, ptr %v17, align 1
  %t32 = call <8 x i16> @"??BHolder@@QEAA?AT?$__vector@F$07@__clang@@XZ"(ptr %v17)
  store <8 x i16> %t32, ptr %v18, align 1
  %t33 = call <4 x i32> @"??BHolder@@QEAA?AT?$__vector@I$03@__clang@@XZ"(ptr %v17)
  store <4 x i32> %t33, ptr %v19, align 1
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 2
  %t36 = getelementptr inbounds i8, ptr %v18, i64 %t35
  %t37 = load i16, ptr %t36, align 2
  %t38 = sext i32 7 to i64
  %t39 = mul i64 %t38, 2
  %t40 = getelementptr inbounds i8, ptr %v18, i64 %t39
  %t41 = load i16, ptr %t40, align 2
  %t42 = sext i16 %t37 to i32
  %t43 = sext i16 %t41 to i32
  %t44 = add nsw i32 %t42, %t43
  %t45 = sext i32 0 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %v19, i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = add nsw i32 %t44, %t48
  ret i32 %t49
}

define linkonce_odr dso_local <8 x i16> @"??BHolder@@QEAA?AT?$__vector@F$07@__clang@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load <16 x i8>, ptr %t0, align 1
  %t2 = bitcast <16 x i8> %t1 to <8 x i16>
  ret <8 x i16> %t2
}

$"??BHolder@@QEAA?AT?$__vector@F$07@__clang@@XZ" = comdat any

define linkonce_odr dso_local <4 x i32> @"??BHolder@@QEAA?AT?$__vector@I$03@__clang@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load <16 x i8>, ptr %t0, align 1
  %t2 = bitcast <16 x i8> %t1 to <4 x i32>
  ret <4 x i32> %t2
}

$"??BHolder@@QEAA?AT?$__vector@I$03@__clang@@XZ" = comdat any

