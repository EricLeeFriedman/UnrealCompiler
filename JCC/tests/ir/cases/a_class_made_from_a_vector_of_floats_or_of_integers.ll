target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local <2 x i64> @"?Round@@YA?AT__m128i@@AEBT__m128@@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v29 = alloca <2 x i64>, align 16
  store ptr %a0, ptr %v27, align 8
  store <2 x i64> zeroinitializer, ptr %v29, align 1
  %t0 = load ptr, ptr %v27, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load float, ptr %t3, align 4
  %t5 = fptosi float %t4 to i64
  store i64 %t5, ptr %v29, align 8
  %t6 = load ptr, ptr %v27, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load float, ptr %t9, align 4
  %t11 = fptosi float %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %v29, i64 8
  store i64 %t11, ptr %t12, align 8
  %t13 = load <2 x i64>, ptr %v29, align 1
  ret <2 x i64> %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 16
  %v31 = alloca <4 x float>, align 16
  %v32 = alloca <4 x i32>, align 16
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  store <4 x float> zeroinitializer, ptr %v31, align 1
  store float 0x3FF8000000000000, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v31, i64 4
  store float 0x4004000000000000, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v31, i64 8
  store float 0x400C000000000000, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v31, i64 12
  store float 0x4012000000000000, ptr %t2, align 4
  store <4 x i32> zeroinitializer, ptr %v32, align 1
  store i32 1, ptr %v32, align 4
  %t3 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v32, i64 8
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v32, i64 12
  store i32 4, ptr %t5, align 4
  %t6 = call ptr @"??0P@@QEAA@AEBT__m128@@@Z"(ptr %v33, ptr %v31)
  %t7 = call <2 x i64> @"?Round@@YA?AT__m128i@@AEBT__m128@@@Z"(ptr %v31)
  store <2 x i64> %t7, ptr %m0, align 1
  %t8 = call ptr @"??0P@@QEAA@AEBT__m128i@@@Z"(ptr %v34, ptr %m0)
  %t9 = call ptr @"??0P@@QEAA@M@Z"(ptr %v35, float 0x4000000000000000)
  %t10 = load i32, ptr %v33, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = load i32, ptr %v34, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v35, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t14, %t16
  %t18 = load <4 x i32>, ptr %v32, align 1
  %t19 = bitcast <4 x i32> %t18 to <2 x i64>
  %t20 = call i32 @"?Take@@YAHT__m128i@@@Z"(<2 x i64> %t19)
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??0P@@QEAA@AEBT__m128@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@@QEAA@AEBT__m128@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@AEBT__m128i@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@@QEAA@AEBT__m128i@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@@QEAA@M@Z" = comdat any

define internal i32 @"?Take@@YAHT__m128i@@@Z"(<2 x i64> %a0) {
L0:
  %v25 = alloca <2 x i64>, align 16
  store <2 x i64> %a0, ptr %v25, align 1
  ret i32 10
}

