target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store i32 1, ptr @"?table@@3PAUBoth@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?table@@3PAUBoth@@A", i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?table@@3PAUBoth@@A", i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?table@@3PAUBoth@@A", i64 12
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t4, align 4
  ret void
}

@"?table@@3PAUBoth@@A" = dso_local global [24 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t0 = load i64, ptr %m0, align 8
  %t1 = icmp ult i64 %t0, 4
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = getelementptr inbounds [12 x i8], ptr @"?rows@@3PAY01UBoth@@A", i64 %t0
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t4, align 4
  %t5 = add i64 %t0, 1
  store i64 %t5, ptr %m0, align 8
  br label %L1
L3:
  ret void
}

@"?rows@@3PAY01UBoth@@A" = dso_local global [48 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0Shared@@QEAA@XZ"(ptr @"?shared@@3UShared@@A", i32 1)
  ret void
}

@"?shared@@3UShared@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"??0Shared@@QEAA@XZ"(ptr @"?many@@3PAUShared@@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?many@@3PAUShared@@A", i64 24
  %t2 = call ptr @"??0Shared@@QEAA@XZ"(ptr %t1, i32 1)
  ret void
}

@"?many@@3PAUShared@@A" = dso_local global [48 x i8] zeroinitializer, align 8

@"?element@@3PEAUSecond@@EA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUBoth@@A", i64 16) }>, align 8

@"?whole@@3PEAUSecond@@EA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUBoth@@A", i64 4) }>, align 8

@"?summed@@3PEAUSecond@@EA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUBoth@@A", i64 16) }>, align 8

@"?list@@3PAPEAUSecond@@A" = dso_local global <{ ptr, ptr, ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUBoth@@A", i64 16), ptr getelementptr (i8, ptr @"?rows@@3PAY01UBoth@@A", i64 28), ptr getelementptr (i8, ptr @"?rows@@3PAY01UBoth@@A", i64 40) }>, align 8

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr null, ptr %m0, align 8
  %t0 = icmp eq ptr @"?shared@@3UShared@@A", null
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = load ptr, ptr @"?shared@@3UShared@@A", align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr @"?shared@@3UShared@@A", i64 %t4
  store ptr %t5, ptr %m0, align 8
  br label %L2
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr @"?of_virtual@@3PEAUSecond@@EA", align 8
  ret void
}

@"?of_virtual@@3PEAUSecond@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.5"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 24
  %t2 = getelementptr inbounds i8, ptr @"?many@@3PAUShared@@A", i64 %t1
  store ptr null, ptr %m0, align 8
  %t3 = icmp eq ptr %t2, null
  br i1 %t3, label %L2, label %L1
L1:
  %t4 = load ptr, ptr %t2, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t2, i64 %t7
  store ptr %t8, ptr %m0, align 8
  br label %L2
L2:
  %t9 = load ptr, ptr %m0, align 8
  store ptr %t9, ptr @"?of_virtual_element@@3PEAUSecond@@EA", align 8
  ret void
}

@"?of_virtual_element@@3PEAUSecond@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  %t0 = load atomic i32, ptr @"static.42.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.42.0.guard")
  %t4 = load atomic i32, ptr @"static.42.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v42 = getelementptr inbounds i8, ptr @"static.42.0", i64 0
  store i32 1, ptr %v42, align 4
  %t6 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v42, i64 8
  store i32 3, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v42, i64 12
  store i32 1, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 2, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 3, ptr %t10, align 4
  call void @_Init_thread_footer(ptr @"static.42.0.guard")
  br label %L3
L3:
  %t11 = load ptr, ptr @"?element@@3PEAUSecond@@EA", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr @"?whole@@3PEAUSecond@@EA", align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = load ptr, ptr @"?summed@@3PEAUSecond@@EA", align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  %t19 = load ptr, ptr @"?of_virtual@@3PEAUSecond@@EA", align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  %t22 = load ptr, ptr @"?of_virtual_element@@3PEAUSecond@@EA", align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  %t25 = load ptr, ptr @"static.43.1", align 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  %t28 = load ptr, ptr @"static.44.2", align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t27, %t29
  store i32 %t30, ptr %v45, align 4
  store ptr @"?list@@3PAPEAUSecond@@A", ptr %m0, align 8
  %t31 = getelementptr inbounds i8, ptr @"?list@@3PAPEAUSecond@@A", i64 24
  store ptr %t31, ptr %m1, align 8
  br label %L4
L4:
  %t32 = load ptr, ptr %m0, align 8
  %t33 = load ptr, ptr %m1, align 8
  %t34 = icmp ne ptr %t32, %t33
  br i1 %t34, label %L5, label %L7
L5:
  %t35 = load ptr, ptr %m0, align 8
  %t36 = load ptr, ptr %t35, align 8
  store ptr %t36, ptr %v46, align 8
  %t37 = load ptr, ptr %v46, align 8
  %t38 = load i32, ptr %t37, align 4
  %t39 = load i32, ptr %v45, align 4
  %t40 = add nsw i32 %t39, %t38
  store i32 %t40, ptr %v45, align 4
  br label %L6
L6:
  %t41 = load ptr, ptr %m0, align 8
  %t42 = getelementptr inbounds i8, ptr %t41, i64 8
  store ptr %t42, ptr %m0, align 8
  br label %L4
L7:
  %t43 = load i32, ptr %v45, align 4
  %t44 = mul nsw i32 %t43, 10
  %t45 = load ptr, ptr @"?fixed@@3QEAHEA", align 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t44, %t46
  ret i32 %t47
}

define linkonce_odr dso_local ptr @"??0Shared@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Shared@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 2, ptr %t0, align 4
  br label %L2
L2:
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 9, ptr %t1, align 4
  ret ptr %this
}

$"??0Shared@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.42.0" = internal global [24 x i8] zeroinitializer, align 4

@"static.42.0.guard" = internal global i32 0, align 4

@"static.43.1" = internal global <{ ptr }> <{ ptr getelementptr (i8, ptr @"static.42.0", i64 4) }>, align 8

@"static.44.2" = internal global <{ ptr }> <{ ptr getelementptr (i8, ptr @"static.42.0", i64 16) }>, align 8

$"?v@?$Holder@H@@2HA" = comdat any

@"?v@?$Holder@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\06\00\00\00", comdat, align 4

@"?fixed@@3QEAHEA" = internal constant <{ ptr }> <{ ptr @"?v@?$Holder@H@@2HA" }>, align 8

$"??_8Shared@@7B@" = comdat any

@"??_8Shared@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

