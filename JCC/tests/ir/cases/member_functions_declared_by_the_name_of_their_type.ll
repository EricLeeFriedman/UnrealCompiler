target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?r@@3A6AHH@ZEA" = dso_local constant ptr @"?gg@@YAHH@Z", align 8

define dso_local i32 @"?ff@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?open@G@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 24, i1 false)
  store i32 1, ptr %v32, align 4
  %t0 = getelementptr inbounds i8, ptr %v32, i64 8
  store ptr @"?ff@@YAHH@Z", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v32, i64 16
  %t2 = trunc i32 2 to i16
  store i16 %t2, ptr %t1, align 2
  %t3 = getelementptr inbounds i8, ptr %v32, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 3)
  %t6 = mul nsw i32 %t5, 100
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 24, %t7
  %t9 = getelementptr inbounds i8, ptr %v32, i64 16
  %t10 = load i16, ptr %t9, align 2
  %t11 = sext i16 %t10 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = sext i32 %t12 to i64
  %t14 = add i64 %t8, %t13
  %t15 = load ptr, ptr @"?r@@3A6AHH@ZEA", align 8
  %t16 = call i32 %t15(i32 1)
  %t17 = sext i32 %t16 to i64
  %t18 = add i64 %t14, %t17
  %t19 = trunc i64 %t18 to i32
  ret i32 %t19
}

define internal i32 @"?gg@@YAHH@Z"(i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

