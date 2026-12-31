target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"?names@@YAAEBUStr@@_N@Z"(i1 zeroext %a0) {
L0:
  %v18 = alloca i8, align 1
  %v22 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v18, align 1
  %t1 = load atomic i32, ptr @"static.21.1.guard" unordered, align 4
  %t2 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  br i1 %t4, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.21.1.guard")
  %t5 = load atomic i32, ptr @"static.21.1.guard" unordered, align 4
  %t6 = icmp eq i32 %t5, -1
  br i1 %t6, label %L2, label %L3
L2:
  %v21 = getelementptr inbounds i8, ptr @"static.21.1", i64 0
  %t7 = call ptr @"??0Str@@QEAA@XZ"(ptr %v21)
  %t8 = getelementptr inbounds i8, ptr %v21, i64 16
  %t9 = call ptr @"??0Str@@QEAA@XZ"(ptr %t8)
  %t10 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.21.1.guard")
  br label %L3
L3:
  %t11 = load i8, ptr %v18, align 1
  %t12 = trunc i8 %t11 to i1
  br i1 %t12, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t13 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  store i32 %t13, ptr %v22, align 4
  %t14 = load i32, ptr %v22, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr @"static.20.0", i64 %t15
  %t17 = load i8, ptr %t16, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = xor i1 %t18, true
  br i1 %t19, label %L7, label %L8
L7:
  %t20 = load i32, ptr %v22, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = getelementptr inbounds i8, ptr @"static.20.0", i64 %t21
  %t23 = zext i1 true to i8
  store i8 %t23, ptr %t22, align 1
  %t24 = load i32, ptr %v22, align 4
  %t25 = load i32, ptr %v22, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = mul i64 %t26, 16
  %t28 = getelementptr inbounds i8, ptr @"static.21.1", i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t30, %t24
  store i32 %t31, ptr %t29, align 4
  br label %L8
L8:
  %t32 = load i32, ptr %v22, align 4
  %t33 = sext i32 %t32 to i64
  %t34 = mul i64 %t33, 16
  %t35 = getelementptr inbounds i8, ptr @"static.21.1", i64 %t34
  ret ptr %t35
}

define dso_local i32 @"?static_names@@YAHXZ"() {
L0:
  %t0 = call ptr @"?names@@YAAEBUStr@@_N@Z"(i1 zeroext true)
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = call ptr @"?names@@YAAEBUStr@@_N@Z"(i1 zeroext false)
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  %t8 = load i32, ptr @"?ended@@3HA", align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define dso_local i32 @"?write_builder@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [8 x i8], align 2
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %v47, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??$?0UBuilder@@@WView@@QEAA@AEBUBuilder@@@Z"(ptr %m0, ptr %v47)
  %t1 = call ptr @"??6Writer@@QEAAAEAU0@UWView@@@Z"(ptr %v46, ptr %m0)
  %t2 = load i32, ptr %v46, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?static_names@@YAHXZ"()
  %t1 = call i32 @"?write_builder@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.21.1", i64 16
  call void @"??1Str@@QEAA@XZ"(ptr %t0)
  call void @"??1Str@@QEAA@XZ"(ptr @"static.21.1")
  ret void
}

define linkonce_odr dso_local ptr @"??0Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 5, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UBuilder@@@WView@@QEAA@AEBUBuilder@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call ptr @"?data@Builder@@QEBAPEB_WXZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v30, align 8
  %t6 = call i32 @"?size@Builder@@QEBAHXZ"(ptr %t5)
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0UBuilder@@@WView@@QEAA@AEBUBuilder@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6Writer@@QEAAAEAU0@UWView@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??6Writer@@QEAAAEAU0@UWView@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?data@Builder@@QEBAPEB_WXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?data@Builder@@QEBAPEB_WXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@Builder@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?size@Builder@@QEBAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.20.0" = internal global [2 x i8] c"\00\00", align 1

@"static.21.1" = internal global [32 x i8] zeroinitializer, align 16

@"static.21.1.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

