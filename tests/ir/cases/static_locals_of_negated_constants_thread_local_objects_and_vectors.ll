target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?local_map@@YAPEAHXZ"() {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.32.0")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"static.32.0.thread")
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  %v32 = getelementptr inbounds i8, ptr %t0, i64 0
  %t6 = call i32 @__tlregdtor(ptr @"static.end.0")
  br label %L2
L2:
  %t7 = call ptr @llvm.threadlocal.address.p0(ptr @"static.32.0")
  %t8 = getelementptr inbounds i8, ptr %t7, i64 12
  ret ptr %t8
}

define dso_local i32 @"?hash@@YAHH@Z"(i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"static.35.0", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t0, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  store i32 0, ptr %v37, align 4
  %t0 = sext i32 5 to i64
  %t1 = call i64 @"?last@Hitch@@SA_J_J@Z"(i64 %t0)
  %t2 = sub nsw i32 0, 10
  %t3 = sext i32 %t2 to i64
  %t4 = icmp eq i64 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = sext i32 6 to i64
  %t6 = call i64 @"?last@Hitch@@SA_J_J@Z"(i64 %t5)
  %t7 = sext i32 5 to i64
  %t8 = icmp eq i64 %t6, %t7
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load i32, ptr %v37, align 4
  %t11 = or i32 %t10, 1
  store i32 %t11, ptr %v37, align 4
  br label %L4
L4:
  %t12 = call ptr @"?local_map@@YAPEAHXZ"()
  %t13 = load i32, ptr %t12, align 4
  %t14 = sub nsw i32 0, 1
  %t15 = icmp eq i32 %t13, %t14
  br i1 %t15, label %L5, label %L6
L5:
  %t16 = load i32, ptr %v37, align 4
  %t17 = or i32 %t16, 2
  store i32 %t17, ptr %v37, align 4
  br label %L6
L6:
  %t18 = call i32 @"?hash@@YAHH@Z"(i32 1)
  %t19 = icmp eq i32 %t18, 19349663
  br i1 %t19, label %L7, label %L8
L7:
  %t20 = load i32, ptr %v37, align 4
  %t21 = or i32 %t20, 4
  store i32 %t21, ptr %v37, align 4
  br label %L8
L8:
  %t22 = load i32, ptr %v37, align 4
  ret i32 %t22
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Map@@QEAA@XZ"(ptr @"static.32.0")
  ret void
}

define linkonce_odr dso_local i64 @"?last@Hitch@@SA_J_J@Z"(i64 %a0) comdat {
L0:
  %v20 = alloca i64, align 8
  %v23 = alloca i64, align 8
  store i64 %a0, ptr %v20, align 8
  %t0 = load i64, ptr @"?Last@?1??last@Hitch@@SA_J_J@Z@4_JA", align 8
  store i64 %t0, ptr %v23, align 8
  %t1 = load i64, ptr %v20, align 8
  store i64 %t1, ptr @"?Last@?1??last@Hitch@@SA_J_J@Z@4_JA", align 8
  %t2 = load i64, ptr %v23, align 8
  ret i64 %t2
}

$"?last@Hitch@@SA_J_J@Z" = comdat any

define linkonce_odr dso_local void @"??1Map@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Map@@QEAA@XZ" = comdat any

declare dso_local i32 @__tlregdtor(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.32.0" = internal thread_local global [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF", align 8

@"static.32.0.thread" = internal thread_local global i32 0, align 4

@"static.35.0" = internal constant [16 x i8] c"]\F4f\04\9F@'\01\B7\FF\F9\04K\95\0B\04", align 16

$"?Last@?1??last@Hitch@@SA_J_J@Z@4_JA" = comdat any

@"?Last@?1??last@Hitch@@SA_J_J@Z@4_JA" = linkonce_odr dso_local global i64 18446744073709551606, comdat, align 8

