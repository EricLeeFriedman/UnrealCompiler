target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = trunc i32 3 to i16
  %t1 = call <2 x i64> @"?set1@@YA?AT__m128i@@F@Z"(i16 %t0)
  store <2 x i64> %t1, ptr @"?bias@@3T__m128i@@B", align 1
  ret void
}

@"?bias@@3T__m128i@@B" = internal global [16 x i8] zeroinitializer, align 16

@"?plain@@3T__m128i@@B" = internal constant [16 x i8] c"\01\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00", align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca <2 x i64>, align 16
  %v21 = alloca <8 x i16>, align 16
  %t0 = trunc i32 4 to i16
  %t1 = call <2 x i64> @"?set1@@YA?AT__m128i@@F@Z"(i16 %t0)
  %t2 = call <2 x i64> @"?add_bias@@YA?AT__m128i@@T1@@Z"(<2 x i64> %t1)
  store <2 x i64> %t2, ptr %v20, align 1
  %t3 = load <2 x i64>, ptr %v20, align 1
  %t4 = bitcast <2 x i64> %t3 to <8 x i16>
  store <8 x i16> %t4, ptr %v21, align 1
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %v21, i64 %t6
  %t8 = load i16, ptr %t7, align 2
  %t9 = sext i32 4 to i64
  %t10 = mul i64 %t9, 2
  %t11 = getelementptr inbounds i8, ptr %v21, i64 %t10
  %t12 = load i16, ptr %t11, align 2
  %t13 = sext i16 %t12 to i32
  %t14 = mul nsw i32 %t13, 100
  %t15 = sext i16 %t8 to i32
  %t16 = add nsw i32 %t15, %t14
  ret i32 %t16
}

define internal <2 x i64> @"?set1@@YA?AT__m128i@@F@Z"(i16 %a0) {
L0:
  %v13 = alloca i16, align 2
  store i16 %a0, ptr %v13, align 2
  %t0 = load i16, ptr %v13, align 2
  %t1 = insertelement <8 x i16> zeroinitializer, i16 %t0, i32 0
  %t2 = load i16, ptr %v13, align 2
  %t3 = insertelement <8 x i16> %t1, i16 %t2, i32 1
  %t4 = load i16, ptr %v13, align 2
  %t5 = insertelement <8 x i16> %t3, i16 %t4, i32 2
  %t6 = load i16, ptr %v13, align 2
  %t7 = insertelement <8 x i16> %t5, i16 %t6, i32 3
  %t8 = load i16, ptr %v13, align 2
  %t9 = insertelement <8 x i16> %t7, i16 %t8, i32 4
  %t10 = load i16, ptr %v13, align 2
  %t11 = insertelement <8 x i16> %t9, i16 %t10, i32 5
  %t12 = load i16, ptr %v13, align 2
  %t13 = insertelement <8 x i16> %t11, i16 %t12, i32 6
  %t14 = load i16, ptr %v13, align 2
  %t15 = insertelement <8 x i16> %t13, i16 %t14, i32 7
  %t16 = bitcast <8 x i16> %t15 to <2 x i64>
  ret <2 x i64> %t16
}

define internal <2 x i64> @"?add_bias@@YA?AT__m128i@@T1@@Z"(<2 x i64> %a0) {
L0:
  %v17 = alloca <2 x i64>, align 16
  store <2 x i64> %a0, ptr %v17, align 1
  %t0 = load <2 x i64>, ptr %v17, align 1
  %t1 = bitcast <2 x i64> %t0 to <8 x i16>
  %t2 = load <2 x i64>, ptr @"?bias@@3T__m128i@@B", align 1
  %t3 = bitcast <2 x i64> %t2 to <8 x i16>
  %t4 = add <8 x i16> %t1, %t3
  %t5 = bitcast <8 x i16> %t4 to <2 x i64>
  %t6 = load <2 x i64>, ptr @"?plain@@3T__m128i@@B", align 1
  %t7 = add <2 x i64> %t5, %t6
  ret <2 x i64> %t7
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

