target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?one@@3USquare@@B" = internal constant <{ ptr }> <{ ptr @"??_7Square@@6B@" }>, align 8

@"?held@@3UHolder@@B" = internal constant <{ [8 x i8], ptr }> <{ [8 x i8] c"\07\00\00\00\00\00\00\00", ptr @"??_7Square@@6B@" }>, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?ask@@YAHAEBUShape@@@Z"(ptr @"?one@@3USquare@@B")
  store i32 %t0, ptr @"?asked@@3HB", align 4
  ret void
}

@"?asked@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?held@@3UHolder@@B", i64 8
  %t1 = call i32 @"?ask@@YAHAEBUShape@@@Z"(ptr %t0)
  store i32 %t1, ptr @"?asked_inside@@3HB", align 4
  ret void
}

@"?asked_inside@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v72 = alloca i32, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t0, ptr %v72, align 4
  %t1 = load i32, ptr %v72, align 4
  %t2 = mul nsw i32 %t1, 2
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v72, align 4
  %t5 = load i32, ptr %v72, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t6, 12
  store i32 %t7, ptr %v72, align 4
  %t8 = load i32, ptr %v72, align 4
  %t9 = call i32 @"?kept@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 3
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v72, align 4
  %t12 = load i32, ptr %v72, align 4
  %t13 = call i32 @"?ask@@YAHAEBUShape@@@Z"(ptr @"?one@@3USquare@@B")
  %t14 = add nsw i32 %t12, %t13
  %t15 = getelementptr inbounds i8, ptr @"?held@@3UHolder@@B", i64 8
  %t16 = call i32 @"?ask@@YAHAEBUShape@@@Z"(ptr %t15)
  %t17 = add nsw i32 %t14, %t16
  store i32 %t17, ptr %v72, align 4
  %t18 = load i32, ptr %v72, align 4
  %t19 = mul nsw i32 %t18, 2
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t20 = phi i32 [ 1, %L7 ], [ 0, %L8 ]
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v72, align 4
  %t22 = load i32, ptr %v72, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = mul nsw i32 2, 3
  %t25 = add nsw i32 %t23, %t24
  %t26 = add nsw i32 %t25, 1
  store i32 %t26, ptr %v72, align 4
  %t27 = load i32, ptr %v72, align 4
  %t28 = trunc i64 64 to i32
  %t29 = add nsw i32 %t27, %t28
  %t30 = trunc i64 32 to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v72, align 4
  %t32 = load i32, ptr %v72, align 4
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"?ask@@YAHAEBUShape@@@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr %v41, align 8
  %t7 = call i32 @"?twice@Shape@@QEBAHXZ"(ptr %t6)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v41, align 8
  %t11 = call i32 @"?sides@Shape@@UEBAHXZ"(ptr %t10)
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"?ask@@YAHAEBUShape@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?kept@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 5, ptr %v28, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v28, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"?raise@@YAHUCount@@@Z"(i32 %t0)
  store i32 %t1, ptr %v29, align 4
  %t2 = load i32, ptr %v29, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v28, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"?kept@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@Shape@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 2
  ret i32 %t5
}

$"?twice@Shape@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sides@Shape@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?sides@Shape@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?raise@@YAHUCount@@@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v25, align 4
  %t2 = load i32, ptr %v25, align 4
  ret i32 %t2
}

$"?raise@@YAHUCount@@@Z" = comdat any

@"??_7Square@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?sides@Square@@UEBAHXZ"], comdat, align 8

$"??_7Square@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?sides@Square@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?sides@Square@@UEBAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

