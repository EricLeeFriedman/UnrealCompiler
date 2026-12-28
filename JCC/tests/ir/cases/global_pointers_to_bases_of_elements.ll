target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?table@@3PAUBoth@@A" = dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00", align 16

@"?rows@@3PAY01UBoth@@A" = dso_local global [48 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00", align 16

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Shared@@QEAA@XZ"(ptr @"?shared@@3UShared@@A", i32 1)
  ret void
}

@"?shared@@3UShared@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Shared@@QEAA@XZ"(ptr @"?many@@3PAUShared@@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?many@@3PAUShared@@A", i64 24
  %t2 = call ptr @"??0Shared@@QEAA@XZ"(ptr %t1, i32 1)
  ret void
}

@"?many@@3PAUShared@@A" = dso_local global [48 x i8] zeroinitializer, align 16

@"?element@@3PEAUSecond@@EA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUBoth@@A", i64 16) }>, align 8

@"?whole@@3PEAUSecond@@EA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUBoth@@A", i64 4) }>, align 8

@"?summed@@3PEAUSecond@@EA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUBoth@@A", i64 16) }>, align 8

@"?list@@3PAPEAUSecond@@A" = dso_local global <{ ptr, ptr, ptr }> <{ ptr getelementptr (i8, ptr @"?table@@3PAUBoth@@A", i64 16), ptr getelementptr (i8, ptr @"?rows@@3PAY01UBoth@@A", i64 28), ptr getelementptr (i8, ptr @"?rows@@3PAY01UBoth@@A", i64 40) }>, align 16

define internal void @"global.init.2"() {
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

define internal void @"global.init.3"() {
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
  %t0 = load ptr, ptr @"?element@@3PEAUSecond@@EA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?whole@@3PEAUSecond@@EA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr @"?summed@@3PEAUSecond@@EA", align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr @"?of_virtual@@3PEAUSecond@@EA", align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr @"?of_virtual_element@@3PEAUSecond@@EA", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr @"static.43.1", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = load ptr, ptr @"static.44.2", align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v45, align 4
  store ptr @"?list@@3PAPEAUSecond@@A", ptr %m0, align 8
  %t20 = getelementptr inbounds i8, ptr @"?list@@3PAPEAUSecond@@A", i64 24
  store ptr %t20, ptr %m1, align 8
  br label %L1
L1:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load ptr, ptr %m1, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L2, label %L4
L2:
  %t24 = load ptr, ptr %m0, align 8
  %t25 = load ptr, ptr %t24, align 8
  store ptr %t25, ptr %v46, align 8
  %t26 = load ptr, ptr %v46, align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = load i32, ptr %v45, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v45, align 4
  br label %L3
L3:
  %t30 = load ptr, ptr %m0, align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 8
  store ptr %t31, ptr %m0, align 8
  br label %L1
L4:
  %t32 = load i32, ptr %v45, align 4
  %t33 = mul nsw i32 %t32, 10
  %t34 = load ptr, ptr @"?fixed@@3QEAHEA", align 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t33, %t35
  ret i32 %t36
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

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.42.0" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00", align 16

@"static.43.1" = internal global <{ ptr }> <{ ptr getelementptr (i8, ptr @"static.42.0", i64 4) }>, align 8

@"static.44.2" = internal global <{ ptr }> <{ ptr getelementptr (i8, ptr @"static.42.0", i64 16) }>, align 8

$"?v@?$Holder@H@@2HA" = comdat any

@"?v@?$Holder@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\06\00\00\00", comdat, align 4

@"?fixed@@3QEAHEA" = internal constant <{ ptr }> <{ ptr @"?v@?$Holder@H@@2HA" }>, align 8

$"??_8Shared@@7B@" = comdat any

@"??_8Shared@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

