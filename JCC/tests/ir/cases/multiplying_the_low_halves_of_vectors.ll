target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local <2 x i64> @"?mul_u@@YA?AT__m128i@@T?$__vector@H$03@__clang@@0@Z"(<4 x i32> %a0, <4 x i32> %a1) {
L0:
  %v13 = alloca <4 x i32>, align 16
  %v14 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v13, align 1
  store <4 x i32> %a1, ptr %v14, align 1
  %t0 = load <4 x i32>, ptr %v13, align 1
  %t1 = load <4 x i32>, ptr %v14, align 1
  %t2 = bitcast <4 x i32> %t0 to <2 x i64>
  %t3 = and <2 x i64> %t2, <i64 4294967295, i64 4294967295>
  %t4 = bitcast <4 x i32> %t1 to <2 x i64>
  %t5 = and <2 x i64> %t4, <i64 4294967295, i64 4294967295>
  %t6 = mul <2 x i64> %t3, %t5
  %t7 = bitcast <2 x i64> %t6 to <4 x i32>
  %t8 = bitcast <4 x i32> %t7 to <2 x i64>
  ret <2 x i64> %t8
}

define dso_local <2 x i64> @"?mul_s@@YA?AT__m128i@@T?$__vector@H$03@__clang@@0@Z"(<4 x i32> %a0, <4 x i32> %a1) {
L0:
  %v16 = alloca <4 x i32>, align 16
  %v17 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v16, align 1
  store <4 x i32> %a1, ptr %v17, align 1
  %t0 = load <4 x i32>, ptr %v16, align 1
  %t1 = load <4 x i32>, ptr %v17, align 1
  %t2 = bitcast <4 x i32> %t0 to <2 x i64>
  %t4 = shl <2 x i64> %t2, <i64 32, i64 32>
  %t3 = ashr <2 x i64> %t4, <i64 32, i64 32>
  %t5 = bitcast <4 x i32> %t1 to <2 x i64>
  %t7 = shl <2 x i64> %t5, <i64 32, i64 32>
  %t6 = ashr <2 x i64> %t7, <i64 32, i64 32>
  %t8 = mul <2 x i64> %t3, %t6
  %t9 = bitcast <2 x i64> %t8 to <4 x i32>
  %t10 = bitcast <4 x i32> %t9 to <2 x i64>
  ret <2 x i64> %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca <4 x i32>, align 16
  %v21 = alloca <4 x i32>, align 16
  %v22 = alloca <2 x i64>, align 16
  %v23 = alloca <2 x i64>, align 16
  store <4 x i32> zeroinitializer, ptr %v20, align 1
  store i32 3, ptr %v20, align 4
  %t0 = sub nsw i32 0, 1
  %t1 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 %t0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v20, i64 8
  store i32 7, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v20, i64 12
  store i32 9, ptr %t3, align 4
  store <4 x i32> zeroinitializer, ptr %v21, align 1
  store i32 5, ptr %v21, align 4
  %t4 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = sub nsw i32 0, 4
  %t6 = getelementptr inbounds i8, ptr %v21, i64 8
  store i32 %t5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v21, i64 12
  store i32 11, ptr %t7, align 4
  %t8 = load <4 x i32>, ptr %v21, align 1
  %t9 = load <4 x i32>, ptr %v20, align 1
  %t10 = call <2 x i64> @"?mul_u@@YA?AT__m128i@@T?$__vector@H$03@__clang@@0@Z"(<4 x i32> %t9, <4 x i32> %t8)
  store <2 x i64> %t10, ptr %v22, align 1
  %t11 = load <4 x i32>, ptr %v21, align 1
  %t12 = load <4 x i32>, ptr %v20, align 1
  %t13 = call <2 x i64> @"?mul_s@@YA?AT__m128i@@T?$__vector@H$03@__clang@@0@Z"(<4 x i32> %t12, <4 x i32> %t11)
  store <2 x i64> %t13, ptr %v23, align 1
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr %v22, i64 %t15
  %t17 = load i64, ptr %t16, align 8
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %v22, i64 %t19
  %t21 = load i64, ptr %t20, align 8
  %t22 = sext i32 65535 to i64
  %t23 = and i64 %t21, %t22
  %t24 = add nsw i64 %t17, %t23
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %v23, i64 %t26
  %t28 = load i64, ptr %t27, align 8
  %t29 = sext i32 10 to i64
  %t30 = mul nsw i64 %t28, %t29
  %t31 = add nsw i64 %t24, %t30
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr %v23, i64 %t33
  %t35 = load i64, ptr %t34, align 8
  %t36 = sext i32 1000 to i64
  %t37 = mul nsw i64 %t35, %t36
  %t38 = add nsw i64 %t31, %t37
  %t39 = trunc i64 %t38 to i32
  ret i32 %t39
}

