target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v45 = alloca [4 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 16, i1 false)
  store i32 1, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v45, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v45, i64 %t4
  %t6 = call i32 @"??$?RPEAH@next_fn@@QEBAHPEAHJ@Z"(ptr %m0, ptr %t5, i32 2)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v45, i64 %t9
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v45, i64 %t12
  %t14 = call i32 @"??$?RPEAHPEAH@next_fn@@QEBAHPEAH0@Z"(ptr %m1, ptr %t13, ptr %t10)
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t7, %t15
  %t17 = zext i1 true to i32
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 false to i32
  %t21 = add nsw i32 %t19, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$?RPEAH@next_fn@@QEBAHPEAHJ@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  store i32 %a1, ptr %v35, align 4
  ret i32 3
}

$"??$?RPEAH@next_fn@@QEBAHPEAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RPEAHPEAH@next_fn@@QEBAHPEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  ret i32 4
}

$"??$?RPEAHPEAH@next_fn@@QEBAHPEAH0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

