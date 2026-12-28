target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca <4 x i32>, align 16
  %v22 = alloca <4 x i32>, align 16
  %v23 = alloca <4 x i32>, align 16
  store <4 x i32> zeroinitializer, ptr %v21, align 1
  store i32 1, ptr %v21, align 4
  %t0 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v21, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v21, i64 12
  store i32 4, ptr %t2, align 4
  store <4 x i32> zeroinitializer, ptr %v22, align 1
  store i32 5, ptr %v22, align 4
  %t3 = getelementptr inbounds i8, ptr %v22, i64 4
  store i32 6, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v22, i64 8
  store i32 7, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v22, i64 12
  store i32 8, ptr %t5, align 4
  %t6 = load <4 x i32>, ptr %v22, align 1
  %t7 = load <4 x i32>, ptr %v21, align 1
  %t8 = call <4 x i32> @"?shuffle@?$shuffled@T?$__vector@H$03@__clang@@$0A@$00$03$04@@SA?AT?$__vector@H$03@__clang@@T23@0@Z"(<4 x i32> %t7, <4 x i32> %t6)
  store <4 x i32> %t8, ptr %v23, align 1
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v23, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v23, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t12, %t16
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v23, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t17, %t21
  %t23 = sub nsw i32 %t22, 1
  ret i32 %t23
}

define linkonce_odr dso_local <4 x i32> @"?shuffle@?$shuffled@T?$__vector@H$03@__clang@@$0A@$00$03$04@@SA?AT?$__vector@H$03@__clang@@T23@0@Z"(<4 x i32> %a0, <4 x i32> %a1) comdat {
L0:
  %v17 = alloca <4 x i32>, align 16
  %v18 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v17, align 1
  store <4 x i32> %a1, ptr %v18, align 1
  %t0 = load <4 x i32>, ptr %v17, align 1
  %t1 = load <4 x i32>, ptr %v18, align 1
  %t2 = shufflevector <4 x i32> %t0, <4 x i32> %t1, <4 x i32> <i32 0, i32 1, i32 4, i32 5>
  ret <4 x i32> %t2
}

$"?shuffle@?$shuffled@T?$__vector@H$03@__clang@@$0A@$00$03$04@@SA?AT?$__vector@H$03@__clang@@T23@0@Z" = comdat any

