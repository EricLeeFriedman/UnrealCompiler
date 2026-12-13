target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store ptr @"?Dispatch@@YAXPEBEPEAE_K@Z", ptr @"?Enc@@3P6AXPEBEPEAE_K@ZEA", align 8
  ret void
}

@"?Enc@@3P6AXPEBEPEAE_K@ZEA" = internal global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 1
  %v30 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v29, i8 0, i64 4, i1 false)
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v29, align 1
  %t1 = getelementptr inbounds i8, ptr %v29, i64 1
  %t2 = trunc i32 2 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v29, i64 2
  %t4 = trunc i32 3 to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v29, i64 3
  %t6 = trunc i32 4 to i8
  store i8 %t6, ptr %t5, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v30, i8 0, i64 4, i1 false)
  %t7 = trunc i32 8 to i8
  store i8 %t7, ptr %v30, align 1
  %t8 = getelementptr inbounds i8, ptr %v30, i64 1
  %t9 = trunc i32 8 to i8
  store i8 %t9, ptr %t8, align 1
  %t10 = getelementptr inbounds i8, ptr %v30, i64 2
  %t11 = trunc i32 8 to i8
  store i8 %t11, ptr %t10, align 1
  %t12 = getelementptr inbounds i8, ptr %v30, i64 3
  %t13 = trunc i32 8 to i8
  store i8 %t13, ptr %t12, align 1
  %t14 = load ptr, ptr @"?Enc@@3P6AXPEBEPEAE_K@ZEA", align 8
  %t15 = sext i32 4 to i64
  call void %t14(ptr %v29, ptr %v30, i64 %t15)
  %t16 = load ptr, ptr @"?Enc@@3P6AXPEBEPEAE_K@ZEA", align 8
  %t17 = sext i32 2 to i64
  call void %t16(ptr %v29, ptr %v30, i64 %t17)
  %t18 = sext i32 0 to i64
  %t19 = getelementptr inbounds i8, ptr %v30, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = zext i8 %t20 to i32
  %t22 = mul nsw i32 %t21, 1000
  %t23 = sext i32 1 to i64
  %t24 = getelementptr inbounds i8, ptr %v30, i64 %t23
  %t25 = load i8, ptr %t24, align 1
  %t26 = zext i8 %t25 to i32
  %t27 = mul nsw i32 %t26, 100
  %t28 = add nsw i32 %t22, %t27
  %t29 = sext i32 2 to i64
  %t30 = getelementptr inbounds i8, ptr %v30, i64 %t29
  %t31 = load i8, ptr %t30, align 1
  %t32 = zext i8 %t31 to i32
  %t33 = mul nsw i32 %t32, 10
  %t34 = add nsw i32 %t28, %t33
  %t35 = sext i32 3 to i64
  %t36 = getelementptr inbounds i8, ptr %v30, i64 %t35
  %t37 = load i8, ptr %t36, align 1
  %t38 = zext i8 %t37 to i32
  %t39 = add nsw i32 %t34, %t38
  %t40 = load ptr, ptr @"?Enc@@3P6AXPEBEPEAE_K@ZEA", align 8
  %t41 = icmp eq ptr %t40, @"?EncSW@@YAXPEBEPEAE_K@Z"
  %t42 = zext i1 %t41 to i32
  %t43 = add nsw i32 %t39, %t42
  ret i32 %t43
}

define internal void @"?Dispatch@@YAXPEBEPEAE_K@Z"(ptr %a0, ptr %a1, i64 %a2) {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca i64, align 8
  store ptr %a0, ptr %v19, align 8
  store ptr %a1, ptr %v20, align 8
  store i64 %a2, ptr %v21, align 8
  call void @"?Pick@@YAXXZ"()
  %t0 = load ptr, ptr @"?Enc@@3P6AXPEBEPEAE_K@ZEA", align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i64, ptr %v21, align 8
  call void %t0(ptr %t1, ptr %t2, i64 %t3)
  ret void
}

define internal void @"?EncSW@@YAXPEBEPEAE_K@Z"(ptr %a0, ptr %a1, i64 %a2) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i64, align 8
  %v27 = alloca i64, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  store i64 %a2, ptr %v25, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v27, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v27, align 8
  %t2 = load i64, ptr %v25, align 8
  %t3 = icmp ult i64 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v23, align 8
  %t5 = load i64, ptr %v27, align 8
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = load ptr, ptr %v24, align 8
  %t9 = load i64, ptr %v27, align 8
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = zext i8 %t11 to i32
  %t13 = zext i8 %t7 to i32
  %t14 = xor i32 %t12, %t13
  %t15 = trunc i32 %t14 to i8
  store i8 %t15, ptr %t10, align 1
  br label %L3
L3:
  %t16 = load i64, ptr %v27, align 8
  %t17 = add i64 %t16, 1
  store i64 %t17, ptr %v27, align 8
  br label %L1
L4:
  ret void
}

define internal void @"?Pick@@YAXXZ"() {
L0:
  store ptr @"?EncSW@@YAXPEBEPEAE_K@Z", ptr @"?Enc@@3P6AXPEBEPEAE_K@ZEA", align 8
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

