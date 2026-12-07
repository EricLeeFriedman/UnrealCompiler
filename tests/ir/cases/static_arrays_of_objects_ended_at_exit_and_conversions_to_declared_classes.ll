target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"?names@@YAAEBUStr@@_N@Z"(i1 zeroext %a0) {
L0:
  %v18 = alloca i8, align 1
  %v22 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v18, align 1
  %t1 = load atomic i32, ptr @"static.20.0.guard" unordered, align 4
  %t2 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  br i1 %t4, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.20.0.guard")
  %t5 = load atomic i32, ptr @"static.20.0.guard" unordered, align 4
  %t6 = icmp eq i32 %t5, -1
  br i1 %t6, label %L2, label %L3
L2:
  %v20 = getelementptr inbounds i8, ptr @"static.20.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 1 %v20, i8 0, i64 2, i1 false)
  %t7 = zext i1 false to i8
  store i8 %t7, ptr %v20, align 1
  %t8 = getelementptr inbounds i8, ptr %v20, i64 1
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %t8, align 1
  call void @_Init_thread_footer(ptr @"static.20.0.guard")
  br label %L3
L3:
  %t10 = load atomic i32, ptr @"static.21.0.guard" unordered, align 4
  %t11 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp sgt i32 %t10, %t12
  br i1 %t13, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.21.0.guard")
  %t14 = load atomic i32, ptr @"static.21.0.guard" unordered, align 4
  %t15 = icmp eq i32 %t14, -1
  br i1 %t15, label %L5, label %L6
L5:
  %v21 = getelementptr inbounds i8, ptr @"static.21.0", i64 0
  %t16 = call ptr @"??0Str@@QEAA@XZ"(ptr %v21)
  %t17 = getelementptr inbounds i8, ptr %v21, i64 16
  %t18 = call ptr @"??0Str@@QEAA@XZ"(ptr %t17)
  %t19 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.21.0.guard")
  br label %L6
L6:
  %t20 = load i8, ptr %v18, align 1
  %t21 = trunc i8 %t20 to i1
  br i1 %t21, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t22 = phi i32 [ 1, %L7 ], [ 0, %L8 ]
  store i32 %t22, ptr %v22, align 4
  %t23 = load i32, ptr %v22, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = getelementptr inbounds i8, ptr @"static.20.0", i64 %t24
  %t26 = load i8, ptr %t25, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = xor i1 %t27, true
  br i1 %t28, label %L10, label %L11
L10:
  %t29 = load i32, ptr %v22, align 4
  %t30 = sext i32 %t29 to i64
  %t31 = getelementptr inbounds i8, ptr @"static.20.0", i64 %t30
  %t32 = zext i1 true to i8
  store i8 %t32, ptr %t31, align 1
  %t33 = load i32, ptr %v22, align 4
  %t34 = load i32, ptr %v22, align 4
  %t35 = sext i32 %t34 to i64
  %t36 = mul i64 %t35, 16
  %t37 = getelementptr inbounds i8, ptr @"static.21.0", i64 %t36
  %t38 = getelementptr inbounds i8, ptr %t37, i64 8
  %t39 = load i32, ptr %t38, align 4
  %t40 = add nsw i32 %t39, %t33
  store i32 %t40, ptr %t38, align 4
  br label %L11
L11:
  %t41 = load i32, ptr %v22, align 4
  %t42 = sext i32 %t41 to i64
  %t43 = mul i64 %t42, 16
  %t44 = getelementptr inbounds i8, ptr @"static.21.0", i64 %t43
  ret ptr %t44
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
  %t0 = getelementptr inbounds i8, ptr @"static.21.0", i64 16
  call void @"??1Str@@QEAA@XZ"(ptr %t0)
  call void @"??1Str@@QEAA@XZ"(ptr @"static.21.0")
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

@"static.20.0" = internal global [2 x i8] zeroinitializer, align 1

@"static.20.0.guard" = internal global i32 0, align 4

@"static.21.0" = internal global [32 x i8] zeroinitializer, align 8

@"static.21.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

